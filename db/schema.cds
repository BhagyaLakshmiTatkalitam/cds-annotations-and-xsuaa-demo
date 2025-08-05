namespace com.test.db;

entity Books {
  key ID : Integer;
  title  : String;
  author : String;
  stock  : Integer;
}

entity Orders {
  key ID : UUID;
  book   : Association to Books;
  quantity : Integer;
  createdAt : Timestamp;
  createdBy : String;
}




entity Pictures {
    key ID : UUID;
    title  : String @mandatory;
  }

entity Storages {
  bar : String @assert.format: '[a-z]ear';
}

entity Displays {
  ID : Integer  @assert.range: [ 0, 3 ];
  length : Decimal  @assert.range: [ 2.1, 10.25 ];
  year : DateTime @assert.range: ['2018-10-31', '2019-01-15'];
  style : String   @assert.range enum { high; medium; low; };
}

// @assert.range: [(0),100]   
// @assert.range: [0,(100)]    
// @assert.range: [(0),(100)]

// @assert.range: [(0),_]  
// @assert.range: [_,(0)]

// entity Books {
//   key ID : UUID;
//   title  : String;
//   author : Association to Authors @assert.target;
// }

// @cds.autoexpose

// entity Books { ...
//   @cds.api.ignore
//   author : Association to Authors;


// }

// entity Books {
//   key ID       : UUID;
//       title    : localized String;
//       descr    : localized String;
//       price    : Decimal;
//       currency : Currency;
// }

// entity OpenBookView as select from Books {*}
//   excluding { price, currency };

//   @cds.search: {
//     element1,         
//     element2 : true,  
//     element3 : false, 
//     assoc1,           
//     assoc2.elementA   
// }
// entity E { }

// @cds.search: { title }
// entity Books { ... }

// entity Books {
//    @Search.fuzzinessThreshold: 0.7
//    title : String;
// }

// entity Books {
//    @Search.ranking: HIGH
//    title         : String;

//    @Search.ranking: LOW
//    publisherName : String;
// }