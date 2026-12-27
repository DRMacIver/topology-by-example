# Countably compact neighbourhoods in biconnected spaces

The [Lipham notebook](../lipham-spaces-study/obstructions/countably-compact.md)
asks in §7 for some local restrictions and limit lemmas. The sequential
implication R4 already follows from Mathlib's instance on sequential countably
compact spaces, even without the separation hypothesis.

## Limits and outer bases

Let a nonempty countable family of closed sets in a countably compact
space be directed downwards. If the intersection lies in an open set,
the open complements cover its closed exterior. A single complement covers
the exterior by directedness. In particular a decreasing sequence of open
sets whose successive closures lie in the preceding open sets is a base
at its intersection. This proves S5 with the shrinking hypothesis as
stated in the formula. In a normal space one can arrange this shrinking
for closed Gδ sets.

In the normal case take such a directed family of preconnected closed sets.
Any proposed separation of the intersection by disjoint closed sets extends
to disjoint open neighbourhoods. One member of the family lies in their
union and so lies on one side. This forces the entire intersection onto the
same side. The empty exterior argument also shows that nonemptiness survives
intersection. This is N1 for directed families.

## Neighbourhoods

In any biconnected space, of two disjoint sets one is totally disconnected,
since otherwise each would contain a nondegenerate connected subset. Apply
this to disjoint open neighbourhoods in the Hausdorff case, and to their
disjoint closures in the Urysohn case. In each case at most one point can
lack a totally disconnected neighbourhood of the indicated kind (S2).

Let F be closed with a point in its interior in a nondegenerate connected
space. A nonempty clopen subset of F lying in its interior is open and
closed in the whole space. Thus if F is proper, clopens cannot give a
neighbourhood base at that point. In particular, in the Hausdorff
biconnected case no compact neighbourhood is possible (R6), since
compact subsets are totally disconnected and compact totally disconnected
Hausdorff spaces have clopen bases. In the countably compact Urysohn case
we obtain the closed countably compact subspace of §§4.1–4.2. The argument
does not need the absence of a dispersion point.

The [5173 proof](../../data/open-problems/solutions/TBE-OP-5173.yaml) and
the stronger [5182 proof](../../data/open-problems/solutions/TBE-OP-5182.yaml)
rule out the proposed zero-dimensionality principle for regular and even
Tychonoff spaces. This leaves the existence problem 11261.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
