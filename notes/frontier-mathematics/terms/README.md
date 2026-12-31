# Saved Lean proofs

[Mathematical notes](../README.md) · [Subject guide](../arguments/README.md) · [Environment](imports.md)

These 79 proofs give 66 examples and 13 impossibility results. An example supplies a type in the specified universe, its topology and the required signed properties. An impossibility proof negates the entire existential statement. The identifiers match the informal arguments. A different construction can establish the same statement.

The proof terms are preserved here for reuse. They do not add declarations, site entries or awards. O021, O040 and O070 make interval membership explicit for elaboration in the current environment. No target changed. In O037 and O042 read the objections to the initial arguments before using the later proofs.

| Subject | Examples | Impossibility proofs |
| --- | --- | --- |
| [Topological groups](../arguments/groups.md) | — | [O006](o001.md#o006), [O052](o052.md#o052), [O062](o052.md#o062), [O069](o068.md#o069) |
| [Homotopy, homology and cell structures](../arguments/homotopy.md) | [O007](o001.md#o007), [O008](o001.md#o008), [O016](o016.md#o016), [O034](o034.md#o034), [O071](o068.md#o071), [O118](o110.md#o118), [O120](o110.md#o120) | — |
| [Charts and one-manifolds](../arguments/manifolds.md) | [O021](o016.md#o021), [O031](o016.md#o031), [O040](o034.md#o040), [O053](o052.md#o053), [O098](o092.md#o098) | — |
| [Order, lattices and specialisation](../arguments/order.md) | [O084](o080.md#o084) | [O113](o110.md#o113) |
| [The Toronto property](../arguments/toronto.md) | — | [O115](o110.md#o115) |
| [Orbits and homeomorphism groups](../arguments/symmetry.md) | [O090](o080.md#o090), [O109](o092.md#o109) | [O063](o052.md#o063) |
| [Dense sets and homogeneity](../arguments/dense.md) | [O022](o016.md#o022), [O042](o034.md#o042), [O081](o080.md#o081), [O104](o092.md#o104), [O116](o110.md#o116) | — |
| [Connectedness, paths and dispersion](../arguments/paths.md) | [O001](o001.md#o001), [O003](o001.md#o003), [O017](o016.md#o017), [O025](o016.md#o025), [O037](o034.md#o037), [O039](o034.md#o039), [O048](o034.md#o048), [O055](o052.md#o055), [O057](o052.md#o057), [O073](o068.md#o073), [O087](o080.md#o087), [O088](o080.md#o088), [O089](o080.md#o089), [O114](o110.md#o114) | [O078](o068.md#o078) |
| [Dimension and refinements](../arguments/dimension.md) | [O080](o080.md#o080), [O103](o092.md#o103), [O108](o092.md#o108) | [O036](o034.md#o036) |
| [Stars, kernels and refinements](../arguments/star.md) | [O019](o016.md#o019), [O107](o092.md#o107) | — |
| [Games and selection principles](../arguments/game.md) | [O002](o001.md#o002), [O074](o068.md#o074) | — |
| [Covers of compact subsets](../arguments/compact-covers.md) | [O068](o068.md#o068) | [O106](o092.md#o106) |
| [Small selections from open covers](../arguments/selection.md) | [O070](o068.md#o070), [O077](o068.md#o077) | — |
| [Diagonals, networks and pseudocharacter](../arguments/diagonal.md) | [O010](o001.md#o010), [O014](o001.md#o014), [O018](o016.md#o018) | — |
| [Compactifications and remainders](../arguments/remainders.md) | [O030](o016.md#o030), [O035](o034.md#o035) | [O038](o034.md#o038) |
| [Sequences, tightness and fans](../arguments/sequences.md) | [O096](o092.md#o096), [O119](o110.md#o119) | — |
| [Clopens and disjoint open sets](../arguments/disconnection.md) | [O027](o016.md#o027), [O093](o092.md#o093) | — |
| [Compact sets in sparse spaces](../arguments/compacta.md) | [O009](o001.md#o009), [O064](o052.md#o064), [O083](o080.md#o083) | [O059](o052.md#o059) |
| [Category and completeness](../arguments/category.md) | [O092](o092.md#o092) | — |
| [Normality and covering properties](../arguments/normality.md) | [O050](o034.md#o050), [O065](o052.md#o065), [O067](o052.md#o067), [O085](o080.md#o085), [O110](o110.md#o110) | [O072](o068.md#o072) |
| [Small local bases and countable subspaces](../arguments/countability.md) | [O075](o068.md#o075), [O112](o110.md#o112) | — |
| [Countable compactness and boundedness](../arguments/cardinal-compactness.md) | [O091](o080.md#o091) | — |
| [Selections from ω-covers](../arguments/omega-selection.md) | [O005](o001.md#o005) | — |

## Replay against a built checkout

Run this from the repository root with the pinned Lean library already built. The script reads the fenced statements and terms in these notes and passes them as data to the project's [catalogue checker](../../../tools/check_catalogue.lean). It checks the terms against their stated types, rejects holes and checks axiom dependencies. There is no generated Lean source.

```sh
uv run python notes/frontier-mathematics/terms/replay.py
```

A single label such as O042 can be given as an argument. These are historical proof terms. Changes to definitions or supporting lemmas may require porting them in future.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
