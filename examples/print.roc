## Write text, lines, and lists to standard output and standard error.
app [main!] { pf: platform "https://github.com/niclas-ahden/basic-cli/releases/download/0.32.0/3MnQnCrtfe6XS5qx58MnAGU6iWk8i1N24MYfoejcWeax.tar.zst" }

import pf.OsStr
import pf.Stdout
import pf.Stderr

main! : List(OsStr) => Try({}, _)
main! = |_args| {
	# Write a line to stdout (adds a trailing newline).
	Stdout.line!("Hello, world!")?

	# Write to stdout without a trailing newline.
	Stdout.write!("No newline after me.")?

	# Write a line to stderr (adds a trailing newline).
	Stderr.line!("Hello, error!")?

	# Write to stderr without a trailing newline.
	Stderr.write!("Err with no newline after.")?

	lst = ["Foo", "Bar", "Baz"]
	for str in lst {
		Stdout.line!(str)?
	}

	# Format any value for debugging with `Str.inspect`.
	Stdout.line!(Str.inspect(lst))?

	Ok({})
}
