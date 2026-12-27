---
property: pytkeev
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.pytkeev
lean_proof: 'TopologyByExample.LeftDeletion.Line.pytkeev I'
---
Let $x\in\overline A\setminus A$. If $A$ approaches $x$ from
the right, take the infinite sets $A\cap(x,x+1/n)$ for $n\ge1$.
Each neighbourhood [contains one](../results/neighbourhoods.md).

Otherwise work in an ordinary interval about $x$ in which all
points of $A$ lie to its left. Take all infinite sets $A\cap J$
where $J$ is an open interval with rational endpoints. To see that
these suffice, fix a basic neighbourhood $(a,b)\setminus F$ inside
our interval. Put $O=(a,b)\setminus(F\cup\{x\})$. If no rational
interval in $O$ meets $A$ infinitely often, then $A\cap O$ is
countable and relatively closed in $O$. Indeed, the rational
intervals in $O$ cover it, and each point of $O$ has a neighbourhood
meeting $A$ finitely often.

Choose $a<c<x<d<b$. Adjoin $A\cap O\cap[c,d]$ to $F$. The enlarged
set is small, lies to the left of $x$ and is closed after adjoining
$x$, since any limit point of the added set outside $F\cup\{x\}$
lies in $O\cap[c,d]$. Deleting it from $(c,d)$ gives a neighbourhood
missing $A$, a contradiction. $\blacksquare$
