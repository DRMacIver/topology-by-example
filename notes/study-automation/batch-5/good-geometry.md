# Good manifold: geometry execution parcels

The ordinal foundation is complete and independently reviewed. The Brown
plane-exhaustion parcel is complete, checked and independently reviewed; its
owner now helps with a disjoint controlled-attachment parcel. The remaining manifold obligations are
specified in `staging/theory/study-good-manifold/GEOMETRY.md`; its handoff gives
the nine checked ordinal modules and exact interfaces. The source is Good's
June 1996 manuscript, section 3, and Nyikos's Handbook chapter, especially
p. 652. These are proof-development tasks, not additional topology axioms.

| Owner | Substantial deliverable | Owned implementation paths |
| --- | --- | --- |
| `formal_long_product` | A controlled planar attachment, including prescribed traces and compact fibre containment, with actual homeomorphisms | `Wip/PrueferAttachment*.lean`, `staging/theory/good-planar-attachment/`, `work/good-planar-attachment/` |
| `formal_katetov` | The plane homeomorphism for an increasing countable open exhaustion by planes, or a proved sufficient compatible-exhaustion variant | `Wip/BrownMonotone*.lean`, `staging/theory/good-plane-exhaustion/`, `work/good-plane-exhaustion/` |
| `formal_pathless_cone` | Shared stage interface, transfinite assembly, closed ordinal copy and normality, followed by the manifold's study profile | Existing Good and club-guessing ownership, plus `Wip/GoodManifold*.lean` |

The assembly owner defines the common stage data and coordinates the planar
attachment interface before either owner duplicates it. The exhaustion owner
can work independently on an increasing family of open subspaces homeomorphic
to `ℝ × ℝ`. Source assumptions and ordinal-zero/index shifts must be checked
as described in the geometry note. A family of chart assumptions alone is
not a completed construction. Actual existence proofs are required before
counting the manifold or any of its six expected propagated patterns.

Brown's original theorem is *The monotone union of open n-cells is an open
n-cell*, Proc. Amer. Math. Soc. 12 (1961), 812–814, DOI
10.1090/S0002-9939-1961-0126835-6. The publisher download currently returns
403. Uspenskij's alternative proof is available as arXiv:math/0404372 and in
Topology Proceedings 29 (2005), 385–388; inspect its prerequisite proofs
rather than treating them as trusted inputs. The original source has not yet
been inspected. Do not introduce a Schoenflies or manifold-classification
programme unless the actual construction requires it.

Keep warm targeted endpoint checks, notebooks and substantial handbacks.
No worker changes canonical files, runs a clean build/global tests, or changes
Git state. The coordinator integrates the completed Solomon/Suslin packages
while this geometry proceeds, and owns shared validation and propagation.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
