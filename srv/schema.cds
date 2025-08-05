using com.test.db as db from '../db/schema';

service BookshopService @(requires: 'authenticated-user') {
  
  entity Books @(restrict: [
        {
            grant: ['*'],
            to   : 'Admin'
        },
         {
            grant: ['READ'],
            to   : 'User'
        }
    ])  as projection on db.Books;
  
  entity Orders as projection on db.Orders;
}
//----------------------
@path: 'myCustomServicePath'
service SomeService { ... }


@cds.query.limit: 100
service CatalogService {
  entity Books as projection on my.Books;     //> pages at 100
  @cds.query.limit: 20
  entity Authors as projection on my.Authors; //> pages at 20
}
service AdminService {
  entity Books as projection on my.Books;     //> pages at 1000 (default)
}

@cds.query.limit.default: 20
@cds.query.limit.max: 100
service CatalogService {
  // ...
}
@cds.query.limit: { default: 20, max: 100 }
service AdminService {
  // ...
}

@cds.query.limit.default: 20
service CatalogService {
  @cds.query.limit.max: 100
  entity Books as projection on my.Books;     
  @cds.query.limit: 0
  entity Authors as projection on my.Authors; 
}

service CatalogService {
  entity Books as projection on my.Books order by title asc;
}

