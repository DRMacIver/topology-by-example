---
name: 'Exact selections in the paired construction'
order: 9
status: lean
lean: TopologyByExample.TwinPatches.scheduled_exact
---
## Statement

The [scheduled system](schedule.md) admits exact selections.

## Proof

Suppose $\bigcap_n\overline{p[A_n]}$ is uncountable.
Take [countable samples](sampling.md) with the same projected
closures. For each $n$ put the sample of $A_n$ in both rows
$2n$ and $2n+1$, giving all entries the constant zero label.
The request is eligible. By the [choice of branches](branches.md)
the first sequence uses precisely the even rows. The resulting
terms $x_n\in A_n$ converge to the first twin, and their codes all
differ from its code. $\blacksquare$
