# Bing H and metrization: source audit and package plan

All twelve pages of R. H. Bing, “Metrization of topological spaces”, Canadian
Journal of Mathematics 3 (1951), 175–186, have been inspected visually.

Example H, pp. 185–186, is not Example G. Take an uncountable set P, Q its power
set, and all natural-valued functions on Q. Distinguished points are the binary
membership evaluations of elements of P. Every other point is isolated. A
neighbourhood at a distinguished point consists of that point plus functions
whose values exceed a positive integer at every coordinate and whose parity
agrees with the distinguished point on finitely many coordinates. In particular,
the lower-bound condition is global, not restricted to the selected coordinates.
The source states normality, G-delta closed sets, and failure of collectionwise
normality. The canonical representative here will take P to be the real line,
as does the existing Example G. No pi-Base cross-id is assigned to H.

Theorem 3, pp. 178–179, says regular Hausdorff spaces are metrizable exactly when
they have a countable union of discrete open families forming a basis (the old
term is perfectly screenable). Theorem 10, p. 182, says collectionwise-normal
Moore spaces are metrizable. A development means a sequence of open covers
whose point stars eventually refine every neighbourhood; regularity and T1 are
additional hypotheses for a Moore space. Theorem 9 supplies discrete closed
refinement families for open covers of a developable space.

Theorem 12, pp. 183–184, says point-star refinement implies collectionwise
normality, and the converse fails. Its “fully normal” is the repository's fully-T4
covering property; T1 is not used in the forward proof. Existing Rudin space
already supplies a collectionwise-normal space without this covering property.
The source's own ordinal example is also kept in view, rather than identifying
this terminology with ordinary normality.

The generic collectionwise-normal API will use discrete families of closed
subsets, represented as a set of subsets so that the predicate has the ambient
universe. A theorem will recover arbitrary indexed-family expansions, including
families in larger index universes. No main property is added.

Dependencies: reuse the canonical discrete-family API, full-T4 point-star
refinement, and the existing generic finite binary compatibility proof. The
Nagata–Smirnov sufficiency needed for Theorem 3 is now owned by this C2/T11 parcel;
no other worker is implementing it. First complete H and the collectionwise-
normal/development-to-sigma-discrete-basis package, then integrate the metrization criteria.
Remaining Stone T07 and Heath–Michael T12 obligations remain assigned here.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
