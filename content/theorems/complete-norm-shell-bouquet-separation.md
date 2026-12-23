---
name: Separation axioms in complete norm-shell bouquets
kind: transfer
operator: complete-norm-shell-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t2, result.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~arg1.t2, ~arg1.paracompact, result.normal]
  - [~result.normal, arg1.normal]
  - [~arg1.t2, ~arg1.paracompact, result.paracompact]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.ShellBouquet.baire_separation
lean_proof: "TopologyByExample.ShellBouquet.baire_separation X"
---
## Statement

The [complete norm-shell bouquet](../operators/complete-norm-shell-bouquet.md) over a [$T_1$ space](../properties/t1.md) is a $T_1$ space, and over a [Hausdorff space](../properties/t2.md) it is Hausdorff. The bouquet over a space $X$ is a [Urysohn space](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property. If $X$ is a [paracompact](../properties/paracompact.md) Hausdorff space, then the bouquet is paracompact and [normal](../properties/normal.md). If the bouquet is paracompact or normal, then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split complete Erdős space](../spaces/erdos-split-dispersion-baire/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-baire/t2.md), [regular](../spaces/erdos-split-dispersion-baire/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-baire/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-baire/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. The proof for the [norm-shell bouquet](norm-shell-bouquet-separation.md) uses only these facts, so it applies here. $\blacksquare$
