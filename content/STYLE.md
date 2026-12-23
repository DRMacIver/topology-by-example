# Writing the prose of `content/`

This guide is for whoever writes or rewrites the Markdown bodies under `content/`. Follow it
exactly. The bodies are mathematical exposition for a reader; everything else about a record
(its values, statuses, ids, cross-ids, Lean declarations and bibliography) is structured data in
the front matter, and the site displays it separately.

## What you may change

Only the body: the text after the closing `---` of the front matter. **Never touch the front
matter**: not `name`, `aliases`, `value`, `status`, `lean`, `lean_proof`, `cross_ids`,
`construction`, `sources`, `references` or anything else. Do not add, remove or rename files.
Do not change what a theorem states or what value a file records; if the prose seems to
disagree with the front matter, leave both alone and report it.

## Audience and voice

- The reader is a graduate student or working mathematician who knows general topology at the
  level of a first course (open sets, bases, subspaces, products, compactness, metric spaces).
  Do not explain those; define anything beyond them, or link to the page that does.
- A notion defined in passing is introduced in a sentence of its own, the term in italics, at
  its first use: "A set $A \subseteq X$ is *sequentially closed* if …". In a statement, a short
  apposition after a linked property is fine. A notion defined in passing may be an equivalent
  characterisation of the usual one only if the equivalence is standard or proved on the site.
- British spelling (neighbourhood, realise; metrizable is the standard exception).
- Plain declarative sentences. One idea per sentence. No rhetorical questions, no
  exclamations, no "Note that", "Clearly", "It is easy to see", "Recall that".
- No first-person plural for the project ("we use", "our definition"). "We" is allowed only in
  the mathematical sense inside a proof ("we show that $V$ is open").
- As long as the mathematics needs and no longer. No padding, no summary of what was just said,
  no announcements of what comes next beyond a short "We show that …".
- Do not emphasise the raw size $2^n$ of a Boolean cube or the resulting large count of excluded
  combinations (trivial implication chains eliminate exponential factors automatically); state the
  exclusion theorems, the surviving candidate combinations, and the realised examples directly.

## Forbidden material

The following are editorial guidelines. Use ordinary mathematical vocabulary freely,
including "slice", "base space", "instance", "derived set" and names such as "Kelley space".

1. **Project-internal framing.** Avoid internal study ids (`S1`), terms for roles in the
   project ("slice", "base space", "top space", "row"), bit-strings used as row ids,
   "asserted" and "derived" in the pipeline sense ("(both derived)"); transfer theorems,
   crosswalks, the tools. *Reason:* the
   reader is reading about mathematics, not about how this project stores and checks it; the
   site shows which theorem gives each value from the data.
2. **Inline citation.** "The book", "Steen and Seebach", "Engelking's *General Topology*",
   "π-Base", π-Base ids, "Example N", page numbers. *Reason:* every page has a References
   section generated from the record's `references` and cross-ids. Names of spaces and theorems
   that are people's names (Sorgenfrey line, Arens–Fort space, Lindelöf) are not citations.
3. **The formalisation.** The informal mathematics does not refer to the Lean formalisations:
   no declaration names or code spans, no account of how Mathlib represents something or that
   "the Lean proof takes a different route", and no remark on whether a result is verified,
   formalised or only claimed. *Reason:* the site links each page to its Lean proof and shows
   the status from the front matter. If a Lean proof uses a different mathematical idea worth
   knowing, state the idea as mathematics in an aside (see "Asides and remarks"). This is a
   rule for the content pages; the front page may say that the project is formalised in Lean.

A terminology note may say that other authors use a word differently: say so as terminology
("Some authors include regularity in the definition"), with the citation in `references` (ask for
it to be added if missing; do not add it yourself).

## Proofs

Every proof is complete and checkable, uses the notation fixed on the page it belongs to, and
ends with $\blacksquare$. A proof of one line needs neither a `## Proof` heading nor a "We show
that …" lead-in.

- **Structure.** A long proof states at the start what will be shown ("We show that $s \in S$
  and that $s = M$"), gives each part an italic lead-in naming what that part proves
  (*Claim 1: $s \in S$.*, *Case $t = 0$.*) or a list of cases, and says how the parts combine.
- **If and only if.** One italic lead-in per direction, each naming what the step proves
  (*If $X$ and $Y$ are Lindelöf.*, *A countable base of $X \sqcup Y$ gives one of $X$.*), with
  the direction "parts ⇒ whole" (summands or factors to the sum or product) first.
- **Symmetry.** A case left to symmetry names the symmetry (an order-reversing bijection, a
  homeomorphism swapping two points) so that the reader can carry it out. Use the fixed phrases
  "Exchanging the roles of $X$ and $Y$ gives the same for $Y$" and "exchange the roles of $x$ and
  $y$". When the other case takes only a sentence, write it out instead.
- **Two topologies on one set.** When a proof uses two topologies on the same set (a space and
  the Euclidean line, say), it says which one each set carries ("open in the Euclidean
  topology", "give $W$ the subspace topology of the Euclidean line").
- **Metrics.** A proof that defines a metric checks the metric axioms, the triangle inequality
  included, before using it.
- **The empty case.** Check every proof against the empty space, above all one that uses the
  finite intersection property, a cover or "choose a point". A proof that splits on emptiness
  opens with "If $X$ is empty, …; otherwise …". Enumerating a countable family as
  $x_0, x_1, \dots$ must cover the finite and empty cases: deal with the empty family first and
  then list with repetitions (a surjection from $\mathbb{N}$), or split the cases.
- **Side conditions.** When a side condition such as nonemptiness is part of the theorem, the
  proof names the step that uses it, and a remark after $\blacksquare$ may show with a one-line
  counterexample that it is needed.
- **Citations.** Cite other results on the site by link with their name or statement ("by the
  theorem that [separable metrizable spaces are second countable](…)"), never by id. Link a
  property page at the point where a proof uses that property's equivalent form.
- **Look before writing a general step.** Before writing a general step inline, in a proof or in
  a remark ("a closed subset of a compact set is compact" is first-course material; "a
  preconnected set meeting a clopen set lies in it" is not), check whether a theorem page already
  covers it (`content/theorems/`), and if one does, cite it by link instead.
- **Connectedness.** State a preconnected conclusion or hypothesis as "$C$ is not the union of two
  disjoint nonempty sets open in $C$", and state nonemptiness separately where it is meant (the
  empty set counts as connected, so "connected" alone never implies "nonempty"). State total
  disconnectedness as "every connected subset has at most one point", adding "(the empty set
  counts as connected)" where it matters.

## Asides and remarks

Text after $\blacksquare$ is held to the same standard as the proof: complete, every term
defined on the site or first-course material, every claim proved there or linked to a page that
proves it. Otherwise delete it.

- **Consequences** for other properties may follow a value proof briefly, each with a link to
  the theorem that gives it.
- **Alternatives** ("Alternatively, …") give another complete argument, short, using no notion
  the site does not define.
- **General arguments** belong on theorem pages (see "Factoring"), of whichever kind fits: an
  implication between properties, a statement about a construction, or a *general theorem* (a
  criterion, a lemma, a classical result such as Tychonoff's theorem). An aside is the exception.
  Creating a theorem page is not part of a prose rewrite: when a page you rewrite contains a
  general argument that has no page yet, keep it as a clearly marked aside ("More generally,
  …"), complete as before, and report it as a candidate theorem. Do not delete it and do not
  fold it into the main proof.

## Factoring

A proof about a space is a specific fact about that space plus general theorems. If the proof is
"this space has $Q$, and every space with $Q$ has $P$", the space's page proves $Q$ (a fact) and
the theorem "$Q$ implies $P$" has its own page; $P$ then needs no page of its own. A general
argument that is not an implication between properties (a criterion for first countability of
ordered spaces, a covering lemma) is a general theorem with its own page, which the proof cites
by link. Keep a direct proof only when the argument is genuinely about this space.

> *Before* (lexicographic square, Lindelöf): a page proving that every subset of the square has a
> least upper bound, then that a complete linear order is compact, then that compact spaces are
> Lindelöf.
>
> *After:* the fact page "completely linearly orderable" proves only that the lexicographic order
> on $I^2$ is complete; [completely linearly orderable spaces are compact](…) and
> [compact spaces are Lindelöf](…) have their own pages, and Lindelöf follows from them.

## Structure of each kind of page

**Space (`spaces/<id>/index.md`).**

1. `## Definition`: a self-contained definition: the underlying set, then the topology, by a
   base, neighbourhoods, an order or a construction, whichever is natural. Fix notation here
   ($I = [0, 1]$, $p = (0, 0)$, $C_m$ for the $m$-th column, …) and reuse it on the value
   pages. Define here any notion beyond a first course that the definition needs (ultrafilters,
   ordinals). If the definition is not obviously a topology, prove it in a sentence or two. When
   the definition differs from a better-known characterisation, give that as an
   "Equivalently, …" paragraph with a proof.
2. `## Description`: a short paragraph saying what the space is like and what it shows
   mathematically ("It is compact and first countable but not separable, so first
   countability and compactness together do not give separability"). Name specific
   properties, each linked to the page that proves it (the space's value or fact page, or the
   theorem that gives it): never a vague paraphrase such as "has every countability property",
   and a property with no page of its own only through the page that establishes it (see
   "Links"). It makes no claim not proved on the site.

**Value (`spaces/<id>/<property>.md`).** The proof (see "Proofs"), stating first what is to be
shown if the page title does not make it obvious.

**Fact (a value of a secondary property, e.g. `spaces/<id>/compact.md`).** Written exactly like a
value page, followed, in a sentence, by the values of other properties it gives, each with the
linking theorem. The site lists a space's facts in their own section, so the space's index page
does not.

**Result about a space (`spaces/<id>/results/<id>.md`).** A piece of the space's own theory,
shown in the Results section of the space's page. The front-matter `name` is a short title ("Compact
subsets are countable"). `## Statement`: the result as mathematics about the space, in the notation
fixed on the space's page ($\mathbb{S}$, $I$, …); like a general theorem's, it must say exactly what
the formally verified declaration says. `## Proof`, as for any proof. A result may be included
because it is interesting in its own right, whether or not another proof cites it; say what it is
and prove it, in the same plain tone as everything else (no "remarkably", "beautiful",
"striking"). A result is a specific fact about this one space: an argument that works for every
space with some property is a general theorem (see "Factoring"), and the result's proof cites it.

**Theorem (`theorems/<id>.md`).** `## Statement`: the theorem in one sentence; link each property
in it that is not first-course material. State every side condition the front matter records
("If $X$ and $Y$ are nonempty, …"). `## Proof`. Remarks after the proof follow "Asides and
remarks".

**General theorem (`kind: general`).** The `## Statement` is the only statement the page has, so
it must say exactly what the formally verified declaration named in the front matter says (the
content checker compares them): the same hypotheses (including nonemptiness, countability of an
index set, a topology being the order topology), the same conclusion, and only the direction
proved (if the declaration proves "if", do not write "if and only if"). Fix the notation there.
If you are unsure what the declaration says, leave the statement alone and report it. Cite a
general theorem from other pages by link with its name or statement, like any other theorem.

**Property (`properties/<id>.md`).** `## Definition`: the definition, then standard equivalent
formulations, each introduced by "Equivalently, …" with its reason in a line or two (or a link
to the theorem page that proves it). Never state an equivalent formulation as part of the
definition or without a reason; drop one that merely restates the definition. An auxiliary
notion the definition needs (a complete linear order, the finite intersection property) is
defined in the Definition section before its first use. `## Motivation`: a short paragraph
explaining why the property matters mathematically: what role it plays, how it relates to
neighbouring properties, and which spaces or theorems illustrate it. Each mathematical claim
links to the property, theorem or space page that proves it. `## Conventions` (only if needed):
other names and other authors' variants, stated as terminology; a mathematical claim there needs
a proof or a link, like an "Equivalently".

A definition states what the property *is*, and stops. No disclaimers about what is not assumed,
required or included ("No separation axiom is included", "$X$ need not be T₁", "unlike some
authors, …"); where other authors build in an extra assumption, say so positively under
Conventions. Conditions and consequences that are part of the definition are fine ("in
particular a complete linear order has a least element"). Check every definition and equivalent
form against the degenerate cases (the empty space, a one-point space), and state such a case
only when it is a true consequence worth stating ("in particular the empty space is separable").

> *Before:* "A space $X$ is **Lindelöf** if every open cover of $X$ has a countable subcover. No
> separation axiom is included."
>
> *After:* the first sentence alone, and under Conventions, "Some authors additionally require a
> Lindelöf space to be regular."

**Operator (`operators/<id>.md`).** `## Definition`: the construction and its topology.
`## Notes`: basic facts a reader needs (which properties it preserves, say), each linking the
theorem page that proves it.

**Axiom (`axioms/<id>.md`).** `## Statement`: the axiom, named in bold in the sentence that
states it ("The **continuum hypothesis** states that …"), then equivalent forms, each with a
reason, as for a property. Consistency results are cited in `references`, never argued. ZFC,
with choice, is the background throughout and need not be mentioned.

**Glossary concept (`glossary/<id>.md`).** For foundational or recurring topological concepts that
are not already properties, spaces, families, constructions, cardinal functions or axioms (such as
the Scott topology on a poset, directed-complete partial orders, the specialisation preorder, or
ultrafilters). `## Definition`: a concise, self-contained mathematical definition with standard
terminology and links to related properties, spaces, constructions, axioms and other glossary
concepts. Front matter carries `name`, optional `aliases`, `topics` (one or more canonical topic
slugs), a single-line `summary`, and optional `references`.

**Problem (`problems/<id>.md`).** `## Statement`: the question in one sentence, every term defined
or linked. `## What is known`: partial and conditional results, each with the axioms it assumes;
every hypothesis named there (an axiom, a cardinal such as $\mathfrak{b}$) is linked to its page
or defined in a sentence. No proofs of results that are only cited, but an implication between
known results carries its one-line reason. Name examples ("the Franklin–Rajagopalan space"),
never "the example above". A section saying in reader terms which combinations of properties
the problem decides, one for one with the combinations in the front matter. No inline
citations: the literature is in `references`.

**Collection of properties (`slices/<id>.md`).** An introduction naming the properties, each
linked to its property page, and saying what is determined: which combinations of them occur.
Then the implications between them, each linked to its theorem page; which combinations occur
and which do not, and whether anything beyond ZFC is needed; and the examples: each example
space linked to its page, with exactly the properties it has and lacks, and how the examples
combine (for instance by disjoint sums, linking the operator or the theorems). Every count or
"none of these … can be omitted" must be exactly true of the listed examples. Write
"combination of properties" or "example" when describing the classification.

## Links

Relative Markdown links to the content file. The link text is the thing's name or statement,
never its id; put a negation inside the link text ("[not Lindelöf](…)"). The target must prove
or define what the link text says: never link a property name to an unrelated page. A property
that has no page of its own is cited through the theorem or fact page that establishes it.

| from | to | link |
|---|---|---|
| `spaces/a/index.md` | space `b` | `[Sorgenfrey plane](../b/index.md)` |
| `spaces/a/<p>.md` | theorem `t` | `[separable metrizable spaces are second countable](../../theorems/t.md)` |
| `spaces/a/<p>.md` | property `q` | `[Lindelöf](../../properties/q.md)` |
| `spaces/a/<p>.md` | result `r` of `a` | `[every compact subset of $\mathbb{S}$ is countable](results/r.md)` |
| `spaces/a/results/r.md` | value `p` of `a`, result `u` of `a` | `[Lindelöf](../p.md)`, `[…](u.md)` |
| `spaces/a/<p>.md` | result `r` of space `b` | `[…](../b/results/r.md)` |
| `theorems/t.md` | result `r` of space `b` | `[…](../spaces/b/results/r.md)` |
| `theorems/t.md` | theorem `u` | `[…](u.md)` |
| `properties/p.md` | property `q` | `[separable](q.md)` |
| `spaces/a/index.md` | glossary concept `g` | `[Scott topology](../../glossary/g.md)` |
| `properties/p.md` | glossary concept `g` | `[specialisation preorder](../glossary/g.md)` |
| `glossary/g.md` | glossary concept `h`, property `q` | `[dcpo](h.md)`, `[sober](../properties/q.md)` |
| `slices/s.md` | space `b`, theorem `t`, property `q` | `[one-point space](../spaces/b/index.md)`, `(../theorems/t.md)`, `(../properties/q.md)` |

A link to a file that does not exist fails the site build.

## Mathematical typesetting

- Inline maths `$…$`, display maths `$$…$$` on lines of their own. Mathematics always goes in
  maths mode, including single letters ($X$, $p$) and numbers in formulas.
- Standard LaTeX that MathJax supports (`\mathbb`, `\mathcal`, `\mathfrak`, `\setminus`,
  `\subseteq`, `\bigcup`, `\emptyset`, `\overline`, `\le`, `\ne`, `\varepsilon`, `\dots`,
  `\sqcup`, `\times`). No macros of our own.
- Fixed notation: $\mathbb{N} = \{0, 1, 2, \dots\}$, $\mathbb{Q}$, $\mathbb{R}$; $I = [0, 1]$;
  intervals $(a, b)$, $[a, b)$, $[a, b]$; balls $B(x, r)$; closure $\overline{A}$; disjoint sum
  $X \sqcup Y$; product $X \times Y$; the continuum $\mathfrak{c}$. In an ordered space write
  the order as $<$, open intervals as $(p, q)$ and rays as $\{s : s < q\}$; for the
  lexicographic square define the order once, $(a, b) < (c, d)$ iff $a < c$, or $a = c$ and
  $b < d$, and do not write $\times_\ell$. Write the Sorgenfrey line as $\mathbb{S}$.
- Property names as words in prose ("Hausdorff", "first countable"); T₂ only as an alternative
  name on the property page.
- **Names and other short strings.** The site typesets inline TeX wherever it shows a record's
  name, aliases, grammatical forms, an axiom's abbreviation, negation and consistency sentence, a
  reference note or a problem's statements, and writes a plain-text form of it where markup cannot
  go (the browser tab title, hover text). In these strings, as in bodies, anything with a
  subscript or superscript operator and every formula is TeX: "$G_\delta$ sets", "the
  continuum hypothesis implies $\mathfrak{t} = \aleph_1$", "$\omega_1^{\mathbb{N}}$",
  "$\omega_1 \le \mathfrak{t} \le \mathfrak{c}$", never `G_δ`, `X^ℕ` or `𝔱 = ℵ₁` as text. A single
  symbol or an established name may stay in Unicode there ("cofinite topology on ℕ", "βℕ", "the
  tower number 𝔱", "ℵ₁-compact"), but if a string, or a heading that joins two strings, also
  needs TeX, write all of its mathematics in TeX. The established Unicode vocabulary is the same
  in bodies and front matter: the separation axioms T₀, T₁, T₂, T₂½, T₃, T₃½, T₄, T₅, T₆, R₀, R₁
  as names, and symbols as prefixes of words (σ-compact, ω-bounded, ℵ₁-compact). In YAML, quote
  a string containing TeX with single quotes (`'$G_\delta$'`), so that backslashes are not
  escapes.

## Examples

**Before** (lexicographic square, Description):

> A compact, first countable Hausdorff space that is not separable. It is the S1 base space for
> the row "first countable, Lindelöf, Hausdorff, but not separable". The book's Example 48 is
> this space. In Lean it is `TopologyByExample.LexicographicSquare`.

**After:**

> The space is [compact](…), [first countable](…) and [Hausdorff](…) but
> [not separable](…): the vertical segments $\{x\} \times (0, 1)$, $x \in I$, are uncountably
> many pairwise disjoint nonempty open sets. So compactness and first countability together do
> not imply separability. Since [compact spaces are Lindelöf](…) and
> [Lindelöf metrizable spaces are separable](…), it is not metrizable.

**Before** (a value page): "Being Lindelöf and not separable, it is not metrizable (both
derived)."

**After:** "Being Lindelöf and not separable, it is not metrizable, since
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md)."
