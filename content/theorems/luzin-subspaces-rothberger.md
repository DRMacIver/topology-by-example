---
name: Luzin subsets of second countable spaces are Rothberger
kind: general
concerns:
  properties: [second-countable, rothberger]
status: lean
lean: TopologyByExample.GroupableLuzin.rothberger_of_luzin
---
## Statement

If $Y$ is an uncountable subset of a
[second countable](../properties/second-countable.md) space $X$
and $Y$ meets every [meagre](../properties/baire.md) subset of $X$
in a countable set, then $Y$ is [Rothberger](../properties/rothberger.md).

## Proof

Choose a countable dense sequence in $Y$. Given a sequence of open covers of
$Y$, choose a member of the $2n$th cover containing the $n$th term. The union
of the chosen sets is dense and open in $Y$. Its complement is nowhere dense
in $Y$ and therefore in $X$. Indeed, any nonempty open subset of $X$ in the
closure of this complement would meet $Y$ in a nonempty relatively open set
contained in the complement. Thus only countably many points remain.
Use the odd covers to cover them one at a time and make arbitrary choices in
any unused rounds. $\blacksquare$
