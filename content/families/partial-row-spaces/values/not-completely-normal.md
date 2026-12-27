---
property: completely-normal
value: false
when: [dense, uncountable-cofinality]
status: lean
lean: TopologyByExample.InitialRows.not_completely_normal
---
Choose $a\in L$ with infinitely many predecessors, possible since
every countable set of positions is bounded. Choose a prefix $p$ of
length greater than $a$. Let $A$ consist of prefixes of length at most
$a$ which disagree with $p$ at some position. Then $A$ misses
$\overline{\{p\}}$ by the [prefix order](../results/specialisation.md).
Testing the bit of $p$ at $a$ shows $p\notin\overline A$.

In any window about $p$, choose an untested $i<a$ and prescribe the
bit opposite to $p(i)$. Also require agreement with $p$ at $a$.
Take a prefix $q$ [satisfying the enlarged test](../results/windows.md).
Its truncation at $a$ lies in $A$. Every open set containing $A$
therefore contains $q$. Thus $\{p\}$ and $A$ cannot have disjoint
neighbourhoods. $\blacksquare$
