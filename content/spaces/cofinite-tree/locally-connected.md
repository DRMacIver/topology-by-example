---
value: true
status: lean
lean: instance
---
Given $x\in U$ with $U$ open, start with $x$ and all its siblings
in $U$. At each subsequent step include every child in $U$ of each
point already included. Let $V$ be the union of these stages.

Each block meeting $V$ either has its parent in $V$ or is the block
to which $x$ belongs as a child. In both cases $V$ contains all the
children of that block lying in $U$, hence all but finitely many.
Thus $V$ is open.

No separation of $V$ can split its trace on a block, since each side
meeting the block would contain all but finitely many of its children.
The initial points must therefore lie on the same side as $x$, and
the same holds inductively for each subsequent stage. Thus $V$ is
connected. $\blacksquare$
