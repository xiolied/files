# Rust Review Notes

## Cargo commands

```bash
cargo new name    # new project
cargo check       # find errors fast
cargo run         # build and run
cargo clippy      # code suggestions
```

## Variables and types

```rust
let x = 5;              // cannot change
let mut y = 10;         // can change
let z: f64 = 1.5;       // explicit type
let total = x as f64 + z;  // convert before mixing types
```

Common types: `i32`, `u32`, `f64`, `bool`, `char`, `usize` (sizes).

## Functions

```rust
fn square(n: i32) -> i32 {
    n * n       // no ; means this value is returned
}
```

Parameter types are required. Adding `;` to that last line throws the value away and returns `()`.

## If and loops

```rust
fn main() {
    let (a, b) = (8, 15);
    let bigger = if a > b { a } else { b };

    for i in 1..=5 {            // 1 to 5 (1..5 stops at 4)
        if i % 2 == 0 {         // even
            println!("{i}");
        }
    }
    println!("{bigger}");
    println!("{}", a + b);      // expressions go outside the {}
}
```

## Strings

```rust
fn main() {
    let a = "oli";                    // &str: borrowed text
    let mut s = String::from(a);      // String: owned, can grow
    s.push('!');                      // one character
    s.push_str(" rust");              // text
    println!("{s} {}", s.len());      // len counts bytes
}
```

## Ownership and borrowing

- Every value has one owner, and is freed when the owner goes out of scope.
- Assigning or passing a `String` moves it. Integers, floats and `bool` are copied.
- At any moment: many readers (`&`) **or** one writer (`&mut`).
- A borrow lasts until its last use.

| Write                | Meaning                               |
| -------------------- | ------------------------------------- |
| `let b = a;`         | move                                  |
| `let b = a.clone();` | separate copy                         |
| `show(&s)`           | lend for reading                      |
| `change(&mut s)`     | lend for changing (`s` must be `mut`) |

## Structs

```rust
struct Book {
    title: String,
    pages: u32,
}

fn show(book: &Book) {
    println!("{} {}", book.title, book.pages);
}

fn main() {
    let book = Book { title: String::from("Something"), pages: 123 };
    show(&book);
}
```
