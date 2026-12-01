# The two Luzin source representatives

The pinned S000147 and S000148 definitions are not interchangeable: they
specify different constructions selected by opposite omega-Rothberger
behaviour. Both are described as uncountable real subsets meeting every
meagre real set countably. Common book-property proofs may be shared, but
the two eventual witness definitions must retain their separate constraints.

The cited Just–Miller–Scheepers–Szeptycki article was checked in its original
arXiv preprint math/9509211. Lemma2.6 constructs the special L inside the
product Z^N, with L+L=Z^N, by pairing points outside previously enumerated
meagre sets. The generic construction is Theorem2.12 in that preprint
(the pinned citation uses published Theorem2.13): it maintains selected
omega-covers through a transfinite recursion. The published PDF was
inaccessible; the numbering difference is recorded rather than assumed away.

Implementation order:
1. A parameterised predicate for uncountable subsets meeting meagre sets
   countably, with inherited metric/separation and category/cardinality facts.
2. CH enumeration of closed nowhere-dense sets (or meagre Fs sets) and
   countable-stage avoidance. CH must imply existence in Lean; no replacement
   Luzin-existence axiom is permitted.
3. Separate special and generic recursions. The generic construction starts
   with a countable dense seed, needed to justify density of unions of chosen
   open sets that contain a prescribed finite subset.
4. Verify source representatives, including any embedding of the special
   Z^N model into the reals, before mapping source IDs. The selection property
   need not become a new inventory column, but witness identity cannot be
   replaced by the common Luzin predicate alone.

The shared category lemmas, actual CH avoidance recursion, paired special
construction in integer sequences, and its six principal chart properties
now compile. The generic selection-preserving recursion and all chart-property proofs
now compile as well; the full staged row has no unresolved main properties. The special witness
uses the article's integer-sequence presentation directly; no real-line
homeomorphism is asserted.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
