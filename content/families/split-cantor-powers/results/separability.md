---
name: 'The separability threshold'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.separable_iff
order: 6
---
## Statement

The power $X^I$ is separable if and only if $|I|\leq\mathfrak c$.

## Proof

*At most continuum many factors.* The countable set of eventually
constant bases gives a dense set in $X$. At an unsplit point
every [basic neighbourhood](../values/first-countable.md)
contains a whole cylinder. At $y^-$, follow $y$ for the prescribed
number of digits and then change a later $1$ to $0$. At $y^+$
change a later $0$ to $1$. In each case the rest of the sequence
can be constant. Apply the
[countable dense set construction](../../../theorems/powers-countable-prefix-density.md).

*Necessity.* Fix $y\in Y$. For a countable dense set $D$ associate
to each coordinate $i$ the function $d\mapsto s_y(d_i)$ on $D$.
Two such functions at distinct coordinates differ, since the open
box imposing the two opposite bits meets $D$. Thus
$|I|\leq 2^{|D|}\leq\mathfrak c$. $\blacksquare$
