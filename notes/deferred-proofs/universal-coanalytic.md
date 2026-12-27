# Coanalytic universal sets under determinacy

`TopologyByExample.OpenProblems.Solutions.tbeOp0999_of_determinacy`
gives a conditional positive answer to TBE-OP-0999. The separate
[negative direction](proper-coanalytic.md) uses constructibility.
No consistency assertion for the determinacy hypothesis is made here.

The hypothesis is determinacy for differences of analytic payoffs on a
fixed finite alphabet. In each round the first player chooses a bit pair,
then the second player chooses one bit. The assumption follows from
projective determinacy by restriction to these games. Hjorth, Humphries
and Miller, Universal sets for pointsets properly on the nth level of the
projective hierarchy, Theorem 2.1(b), author text revised 11 June 2012,
prove the result under projective determinacy at every projective level.
Their introduction attributes the first-level result under Π¹₁ determinacy
to Hjorth in 1996. The argument below uses the difference hypothesis. An injective
Wadge lemma leads to a different universal family.

The first player tries to make the memberships in two coanalytic sets
disagree. This payoff is a difference of analytic sets. If the second set
is non-Borel, the first player cannot win, as that strategy would make the
second set analytic. Thus the second player's strategy gives a continuous
reduction. To make it injective, introduce discarded pairs in the first
player's input, requiring different answers on the two kinds of eventually
constant discarded tails. For each new data bit, insert copies of the
corresponding discarded pair until the two possible replies diverge, then
record the data bit. This forces injectivity without changing the decoded
sequence.

Fix a coanalytic non-Borel W in Cantor space. The parameter is a pair of
continuous selfmaps (f,g) with f injective. Put y in the section when
y ∉ f[Wᶜ] and either y belongs to the range of f or g(y) belongs to W.
This relation is coanalytic. The section pulls back along f to W, so is
non-Borel. Given any target A, choose injective reductions of W to A and
of A to W. These make the section exactly A. The Polish parameter space
and a Borel isomorphism transfer the result to any uncountable Polish space.

The initial nonanalytic set comes from `JacksonMauldin.good_not_analytic`.
The proof of analyticity of its complement is in
`Theorems/UniversalCoanalytic/Seed`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
