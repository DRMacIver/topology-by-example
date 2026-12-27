# Coanalytic universal sets under constructibility

The negative direction of TBE-OP-0999 follows from the existing
`vidnyanszkyCoanalyticInduction_of_satisfies_axL` theorem.
`TopologyByExample.OpenProblems.Solutions.tbeOp0999` specialises the
result to the catalogue definition for Baire space.

The source claim appears in Miller 1995, Question 33.8. The negative
direction is due to Greg Hjorth, Universal co-analytic sets, Proc. Amer.
Math. Soc. 124 (1996), 3867–3873, DOI 10.1090/S0002-9939-96-03494-6.
AMS did not return the paper. I verified the attribution of the negative
direction under V=L in the introduction to Hjorth, Humphries and Miller,
Universal sets for pointsets properly on the nth level of the projective
hierarchy, revised 11 June 2012. The Lean proof is a direct argument
using Vidnyánszky's theorem and does not purport to follow Hjorth's text.

For any proposed coanalytic relation with non-Borel sections on Cantor
space, use coanalytic induction to construct a coanalytic set S projecting
continuously onto Cantor space and missing a point of each section. At each
stage select a fresh point of that section as a forbidden point, avoiding
all previous choices. Interleave the parameter, the forbidden point, an
arbitrary real and a diagonal sequence into a new choice, so that it
avoids all forbidden points so far, including the new one. All choices
are thus disjoint from all forbidden points. For a fixed non-Borel
section T restrict S to choices whose decoded parameter lies in T. If
this restriction were Borel, its continuous image T would be analytic,
whence Borel by Souslin's theorem. The restriction is coanalytic,
non-Borel and omits some point of every section. A Borel isomorphism
transfers this argument to any uncountable Polish space.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
