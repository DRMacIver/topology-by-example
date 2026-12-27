---
name: 'Failure of the D property in every nonempty power'
order: 18
status: lean
lean: TopologyByExample.IdealPoint.System.of_power
---
## Statement

Let $Y$ be Hausdorff with at least two points and $J$ nonempty.
If $C_p(X_{\mathcal I},Y)^J$ is a D-space for a
[one-point space of an ideal](../../ideal-point-spaces/index.md),
then $\mathcal I$ is a D-space in its binary topology. In particular,
$C_p(X,Y)^J$ fails the D property for the ranked ideal space.

## Proof

The diagonal embeds $C_p(X_{\mathcal I},Y)$ as a closed subspace of the power.
Inside it lies the [closed copy of the binary ideal](binary.md).
Closed subspaces of D-spaces inherit the D property, and the
[ranked support ideal](../../../spaces/ranked-ideal/index.md) fails it. $\blacksquare$
