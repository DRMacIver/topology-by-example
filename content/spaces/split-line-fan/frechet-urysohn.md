---
value: true
status: lean
lean: instance
---
Let $x\in\overline A\setminus A$. Each $L_i\cup\{o_{ij}\}$ is open
and carries the ordinary topology. Indeed, an ordinary open subset
of that line meets every other line with the same first index in
an open set obtained by deleting zero, and all other lines in the
empty set. Thus for $x\ne p$ a sequence in $A$ converging to $x$
can be found on a single line.

Now let $x=p$. If $A$ contains origins with unbounded second index,
choose a sequence of these origins whose second indices tend to
infinity. It converges to $p$. Otherwise some $N$ satisfies
$o_{ij}\notin A$ whenever $j\ge N$. If every $L_i$ had a punctured
interval about zero missing $A$, their union together with $p$ and
all $o_{ij}$ for $j\ge N$ would be an open neighbourhood of $p$
missing $A$. Thus on some $L_i$ there are points of $A$ approaching
zero. A sequence of such points converges to $p$, since each open
neighbourhood of $p$ contains a punctured interval on $L_i$.
For $x\in A$ the constant sequence suffices. $\blacksquare$
