---
name: The interval product is not normal
status: lean
lean: TopologyByExample.KojmanShelah.not_normalSpace_prod_unitInterval
references:
- {source: kojman-shelah-dowker, locator: "§3, Claims 8–16 and Theorem 3"}
---
## Statement

The product $X\times[0,1]$ is not normal.

## Proof

Normality would imply countable paracompactness of $X$ by the
[Dowker product theorem](../../../theorems/dowker-product-characterization.md),
since $X$ is [normal](../../../theorems/collectionwise-normal-implies-normal.md)
by [collectionwise normality](../collectionwise-normal.md). This would imply
[countable metacompactness](../../../theorems/countably-paracompact-implies-countably-metacompact.md),
contrary to the [closed-tail obstruction](../countably-metacompact.md). $\blacksquare$
