# The dimension bound for connected HLC spaces

Problem 1195 asks for covering dimension at most one for a connected
separable metrizable space all of whose connected subspaces are locally
connected. This includes the one-point space. The connectedness
hypothesis matters. On a totally disconnected space the condition on
connected subspaces would be automatic.

M. Levin, *Almost n-dimensional spaces*, RIMS Kôkyûroku 1107 (1999),
84–86, [Theorem 4](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1107-12.pdf),
gives the nondegenerate case. The cited paper of Levin and Tymchatyn
is *On the dimension of almost n-dimensional spaces*, Proc. Amer.
Math. Soc. 127 (1999), 2793–2795, DOI 10.1090/S0002-9939-99-04846-7.
The survey was checked directly. The proof in
[HlcDimension](../../lean/TopologyByExample/Theorems/HlcDimension)
supplies the countable separation theorem and the dimension argument
without taking almost n-dimensional spaces as a prerequisite.

## Countable separators

The first step gives the separation theorem of Nishiura and Tymchatyn.
Disjoint closed connected sets admit an open side containing the first
whose closure misses the second and whose frontier is countable.

Two consequences of hereditary local connectedness drive the proof.
Components and quasi-components agree in arbitrary subspaces here.
Also, pairwise disjoint open connected sets attached to a fixed
connected set cannot accumulate at an additional point away from it
if the individual closures miss that point. Otherwise the union with
the point would be connected, but a connected neighbourhood of that
point missing the fixed set could enter none of the open pieces.

If separation fails, successively collect countable witnesses to
disconnection on a countable base. After this saturation the remaining
connection gives a nontrivial connected subspace with no local cuts.
The contradiction uses detours around links of a chain. From the absence
of local cuts one can bypass an interior portion, and by alternating
the two partial crossings one obtains two disjoint closed connected
crossings. Enlarge one to contain a reserved point, leaving the other
apart from it. Repeat inside shrinking neighbourhoods on the reserved
side. This produces precisely the forbidden accumulating open pieces.
The finite crossing argument is in
[Interlace](../../lean/TopologyByExample/Theorems/HlcDimension/Interlace.lean).

## The dimension criterion

Take closed connected neighbourhoods as a basis. Countable separators
allow interpolation in the Urysohn construction so that, except at
countably many points, strict superlevel sets contain relatively clopen
neighbourhoods of all their points after the exceptions are removed.
Use a countable family of functions separating each point from the
outside of each prescribed open neighbourhood.

Given a point and a neighbourhood, choose one such function zero
at the point and one outside the neighbourhood. Add a uniformly
convergent positive weighted sum of the family of total weight one half.
Choose a level strictly between one half and one avoiding the images
of all the countable exceptional sets. On that level omit one summand
at a time. Its removal gives a function whose strict superlevel at
the chosen value minus the omitted weight contains a point where the
omitted function vanishes and excludes the region where it is one.
These superlevels give relatively clopen refinements on the level set.
Thus the level set is zero-dimensional. The open sublevel has frontier
inside it. This gives small inductive dimension at most one, and hence
the required covering dimension bound by second countability and
metrizability.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
