//! A fast acceptor for the TeX lint (`site/render.py`, `lint_tex`): `plain_tex` says yes only to
//! formulas of a small grammar that the reference parser (`latex2mathml`) is known to take, so
//! that the build asks the parser about the others alone. A formula this refuses is not thereby
//! wrong. `tests/test_tex_lint.py` checks, on the real formulas and on random ones, that the
//! parser takes whatever this accepts.
//!
//! The grammar: a sequence of atoms, each with at most one subscript and one superscript.
//! An atom is a letter, a digit, one of a few punctuation marks, a symbol command of `SYMBOLS`,
//! `\{`, `\}` or a spacing command, a braced group that is not empty, a command of `ONE` or `TWO`
//! with that many arguments (braced groups or letters; digits too for `TWO`),
//! `\operatorname{letters}`, or `\text{plain text}`. A script is a
//! letter, a digit, a mark of `SCRIPT_MARKS`, a command of `SYMBOLS` or a braced group.

/// Symbol and operator commands, which take no argument.
pub const SYMBOLS: &[&str] = &[
    "Box", "Delta", "Gamma", "Lambda", "Leftrightarrow", "Longleftrightarrow", "Longrightarrow", "Omega", "Phi",
    "Psi", "Rightarrow", "Sigma", "Theta", "aleph", "alpha", "approx", "arcsin", "arctan", "ast", "beta", "beth",
    "bigcap", "bigcup", "bigoplus", "bigsqcup", "bigvee", "blacksquare", "bot", "cap", "cdot", "cdots", "chi",
    "circ", "clubsuit", "colon", "cong", "cos", "cup", "deg", "delta", "diamondsuit", "dim", "dots", "downarrow",
    "ell", "emptyset", "epsilon", "equiv", "eta", "exists", "exp", "forall", "frown", "gamma", "gcd", "ge", "geq",
    "gg", "hookrightarrow", "iff", "implies", "in", "inf", "infty", "int", "iota", "kappa", "ker", "lVert",
    "lambda", "land", "langle", "lceil", "ldots", "le", "leadsto", "leftarrow", "leftrightarrow", "leq", "lfloor",
    "lim", "liminf", "limsup", "ll", "ln", "log", "longmapsto", "longrightarrow", "lvert", "mapsto", "max", "mid",
    "min", "mu", "ne", "neg", "neq", "ni", "nleq", "nmid", "notin", "nsubseteq", "nu", "omega", "oplus", "otimes",
    "partial", "perp", "phi", "pi", "pm", "prec", "preceq", "prod", "psi", "qquad", "quad", "rVert", "rangle",
    "rceil", "restriction", "rfloor", "rho", "rightarrow", "rightsquigarrow", "rtimes", "rvert", "setminus",
    "sigma", "sim", "simeq", "sin", "smile", "sqcup", "square", "subset", "subseteq", "subsetneq", "succ", "succeq",
    "sum", "sup", "supseteq", "tan", "tau", "theta", "times", "to", "top", "triangle", "triangledown",
    "twoheadrightarrow", "uparrow", "upharpoonright", "varepsilon", "varnothing", "varphi", "vee", "wedge", "xi",
];

/// Commands with one braced argument.
pub const ONE: &[&str] = &[
    "bar", "hat", "mathbb", "mathbf", "mathcal", "mathfrak", "mathrm", "mathscr", "mathsf", "overline", "sqrt",
    "tilde", "widehat", "widetilde",
];

/// Commands with two braced arguments.
pub const TWO: &[&str] = &["binom", "frac", "tfrac"];

/// Sizing delimiter commands (followed by `(`, `)`, `[`, `]`, `|`, `\{`, `\}`).
pub const BIG_DELIMS: &[&str] = &["Big", "Bigl", "Bigr", "big", "bigg", "biggl", "biggr", "bigl", "bigr"];

/// The punctuation that is an atom.
pub const MARKS: &[u8] = b"()[],;:+-*/=<>|!.";

/// The punctuation that may be a script without braces.
pub const SCRIPT_MARKS: &[u8] = b"+-*";

/// The characters of the argument of `\text`.
fn text_char(c: u8) -> bool {
    c.is_ascii_alphanumeric() || matches!(c, b' ' | b',' | b'.' | b'-')
}

fn space(c: u8) -> bool {
    matches!(c, b' ' | b'\n' | b'\t')
}

struct Parser<'a> {
    b: &'a [u8],
    i: usize,
}

impl<'a> Parser<'a> {
    fn skip_space(&mut self) {
        while self.i < self.b.len() && space(self.b[self.i]) {
            self.i += 1;
        }
    }

    /// The letters of a command name at the cursor (after the backslash).
    fn name(&mut self) -> &'a str {
        let b = self.b;
        let start = self.i;
        while self.i < b.len() && b[self.i].is_ascii_alphabetic() {
            self.i += 1;
        }
        std::str::from_utf8(&b[start..self.i]).unwrap_or("")
    }

    /// `{` sequence `}` at the cursor (after spaces), not empty.
    fn group(&mut self, depth: usize) -> bool {
        self.skip_space();
        if self.i >= self.b.len() || self.b[self.i] != b'{' {
            return false;
        }
        self.i += 1;
        if !self.sequence(depth + 1) {
            return false;
        }
        // `sequence` stopped at the closing brace
        self.i += 1;
        true
    }

    /// The argument of a command at the cursor (after spaces): a braced group, a letter or,
    /// with `digit`, a digit.
    fn argument(&mut self, depth: usize, digit: bool) -> bool {
        self.skip_space();
        match self.b.get(self.i) {
            Some(c) if c.is_ascii_alphabetic() || (digit && c.is_ascii_digit()) => {
                self.i += 1;
                true
            }
            Some(b'{') => self.group(depth),
            _ => false,
        }
    }

    /// A command at the cursor (after the backslash) as an atom.
    fn command(&mut self, depth: usize) -> bool {
        if self.i >= self.b.len() {
            return false;
        }
        let c = self.b[self.i];
        if !c.is_ascii_alphabetic() {
            self.i += 1;
            return matches!(c, b'{' | b'}' | b',' | b';' | b'!' | b'|' | b' ');
        }
        let name = self.name();
        if SYMBOLS.binary_search(&name).is_ok() {
            return true;
        }
        if ONE.binary_search(&name).is_ok() {
            return self.argument(depth, false);
        }
        if TWO.binary_search(&name).is_ok() {
            return self.argument(depth, true) && self.argument(depth, true);
        }
        if BIG_DELIMS.binary_search(&name).is_ok() {
            self.skip_space();
            return match self.b.get(self.i) {
                Some(b'(' | b')' | b'[' | b']' | b'|') => {
                    self.i += 1;
                    true
                }
                Some(b'\\') => match self.b.get(self.i + 1) {
                    Some(b'{' | b'}' | b'|') => {
                        self.i += 2;
                        true
                    }
                    _ => false,
                },
                _ => false,
            };
        }
        if name == "operatorname" || name == "text" {
            if self.i >= self.b.len() || self.b[self.i] != b'{' {
                return false;
            }
            self.i += 1;
            let start = self.i;
            let ok: fn(u8) -> bool = if name == "text" { text_char } else { |c| c.is_ascii_alphabetic() };
            while self.i < self.b.len() && ok(self.b[self.i]) {
                self.i += 1;
            }
            if self.i == start || self.i >= self.b.len() || self.b[self.i] != b'}' {
                return false;
            }
            self.i += 1;
            return true;
        }
        false
    }

    /// A script at the cursor (after `_` or `^`).
    fn script(&mut self, depth: usize) -> bool {
        let at = self.i;
        self.skip_space();
        if self.i >= self.b.len() {
            return false;
        }
        let c = self.b[self.i];
        if c.is_ascii_digit() && self.i > at {
            // (after a space the parser takes the whole number as the script, not its first
            // digit: the scripts that follow would be the number's here and the atom's there)
            return false;
        }
        if c.is_ascii_alphanumeric() || SCRIPT_MARKS.contains(&c) {
            self.i += 1;
            return true;
        }
        if c == b'{' {
            return self.group(depth);
        }
        if c == b'\\' {
            self.i += 1;
            if self.i >= self.b.len() || !self.b[self.i].is_ascii_alphabetic() {
                return false;
            }
            let name = self.name();
            return SYMBOLS.binary_search(&name).is_ok();
        }
        false
    }

    /// Atoms with their scripts, one at least, up to the end (at depth 0) or to the closing brace
    /// of the group (left at the cursor).
    fn sequence(&mut self, depth: usize) -> bool {
        if depth > 32 {
            return false;
        }
        // whether there is an atom to take a script, and the scripts it has
        let (mut atom, mut sub, mut sup) = (false, false, false);
        let mut primes = 0;
        let mut atoms = 0usize;
        loop {
            if self.i >= self.b.len() {
                return depth == 0 && atoms > 0;
            }
            let c = self.b[self.i];
            if space(c) {
                self.i += 1;
                continue;
            }
            if c == b'}' {
                return depth > 0 && atoms > 0;
            }
            if c == b'\'' {
                if !atom || sup {
                    return false;
                }
                primes += 1;
                self.i += 1;
                continue;
            }
            if c == b'_' || c == b'^' {
                // The reference parser accepts x'^2 but treats the second
                // prime in x''^2 as an existing superscript.
                if c == b'^' && primes >= 2 {
                    return false;
                }
                let used = if c == b'_' { &mut sub } else { &mut sup };
                if !atom || *used {
                    return false;
                }
                *used = true;
                self.i += 1;
                if !self.script(depth) {
                    return false;
                }
                continue;
            }
            let ok = if c.is_ascii_alphanumeric() || MARKS.contains(&c) {
                self.i += 1;
                true
            } else if c == b'{' {
                self.group(depth)
            } else if c == b'\\' {
                self.i += 1;
                self.command(depth)
            } else {
                false
            };
            if !ok {
                return false;
            }
            atoms += 1;
            primes = 0;
            (atom, sub, sup) = (true, false, false);
        }
    }
}

/// Is `latex` in the grammar of this module (so that the reference parser takes it)?
pub fn plain_tex(latex: &str) -> bool {
    if latex.len() > 4096 {
        return false;
    }
    let mut p = Parser { b: latex.as_bytes(), i: 0 };
    p.sequence(0)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn tables_are_sorted() {
        for table in [SYMBOLS, ONE, TWO, BIG_DELIMS] {
            assert!(table.windows(2).all(|w| w[0] < w[1]));
        }
    }

    #[test]
    fn accepts_and_refuses() {
        for yes in [
            "X", "x_1^2", "x^2_1", "\\omega_1", "2^{\\mathfrak{c}}", "\\{x \\in X : f(x) = 0\\}",
            "\\overline{A} \\subseteq \\bigcup_{n \\in \\omega} U_n", "\\frac{1}{n+1}", "\\operatorname{cl}(A)",
            "A \\text{ is open}", "\\mathbb{R}^n", "f \\colon X \\to Y", "a\\,b", "x_{i_j}", "\\mathbb N^2", "\\tfrac12", "\\overline S", "\\frac1{n}",
            "x'", "x''", "\\tau'", "x'_0", "x_0'", "x'^2", "\\bigl(x\\bigr)", "\\binom{n}{k}", "\\binom rn",
        ] {
            assert!(plain_tex(yes), "{yes}");
        }
        for no in [
            "x''^2", "x''' ^a", "O''^\\in \\mathcal{O}",
            "", "x_1_2", "x^1^2", "^2", "x_", "{", "}", "{}", "\\left( x \\right)", "x^2'", "\\frac{1}", "\\sqrt[3]{x}",
            "\\unknown", "\\begin{cases} a \\end{cases}", "a & b", "x^\\mathbb{R}", "\\mathbb 2", "\\not\\in", "é",
            "\\text{a_b}", "\\operatorname{a b}", "x_{}", "a % b", "\\",
        ] {
            assert!(!plain_tex(no), "{no}");
        }
    }
}
