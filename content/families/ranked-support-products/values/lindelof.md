---
property: lindelof
value: true
status: lean
lean: TopologyByExample.RankedSupports.Mixed.lindelof
lean_proof: 'TopologyByExample.RankedSupports.Mixed.lindelof k'
---
Use coordinates $(j,d)$ with $d$ an admitted label for factor $j$.
All other coordinates vanish identically. Given an open cover,
call a basic cylinder good if it refines a member. We find a
countable set $M$ of labels such that good cylinders testing only
labels in $M$ cover the product.

Fix finite lists of coordinates to test for ones and zeros, and
a finite sequence of factors $j_1,\ldots,j_m$. Consider the family
of all tuples of admitted labels $(t_1,\ldots,t_m)$ for which
adding the zero tests at $(j_i,t_i)$ gives a good cylinder.
Take the countable set from the [avoidance lemma](../results/avoidance.md)
for this family. Close $M$ under adjoining these sets whenever
the two fixed lists use labels in $M$. This takes only countably
many steps, since $J$ is countable and each request uses finitely
many labels.

Given a point $x$, erase every label outside $M$ in each of its
supports. This leaves a point of the product since erasing labels
preserves either rule. Take a good cylinder about this point.
Its positive tests all use labels in $M$. Keep them and the
negative tests with labels in $M$. The remaining negative tests
give a tuple of the kind just considered, entirely outside $M$.

In each position $i$ specify the finitely many sparse sets
covering the support of $x$ in factor $j_i$. The avoidance lemma
replaces the outside tuple by a tuple inside $M$ avoiding all
these sets in the corresponding positions. The resulting good
cylinder contains $x$. Thus the good cylinders on the countable
set of coordinates $J\times M$ cover. Choosing one cover member
above each such cylinder gives a countable subcover. $\blacksquare$
