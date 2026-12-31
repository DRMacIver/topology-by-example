---
name: Simplicial complexes and triangulations
aliases: [simplicial complex, abstract simplicial complex, geometric realisation, triangulation, barycentric subdivision, vertex link, open star]
topics: [algebraic-and-finite]
summary: A collection of finite sets specifies how to glue simplices along their faces. Its geometric realisation carries the weak topology from the closed simplices.
---
## Definition

An **abstract simplicial complex** $K$ is a family of nonempty finite
sets closed under taking nonempty subsets. Its members are **faces**
or **simplices**. A face with $d+1$ elements has dimension $d$.
Faces with two, three and four elements are edges, triangles and
tetrahedra respectively. The elements of the faces are the **vertices**
of $K$. The complex is
**locally finite** if each vertex belongs to only finitely many faces.

The **geometric realisation** $|K|$ consists of the assignments of
nonnegative weights to the vertices with sum one and with
**support** (the set of vertices of positive weight) a face of $K$.
The **closed simplex** of a face $s$ consists of the points with support
contained in $s$. The **open simplex** consists of those with support
exactly $s$ and is the relative interior of the closed simplex.

Give each closed simplex its ordinary Euclidean topology and $|K|$ the
**weak topology**. A subset is open if and only if it meets each closed
simplex in a relatively open set. Each weight is continuous, so the
weights separate points by disjoint open sets. In a finite complex this
topology agrees with the coordinate topology by the finite closed cover
of the realisation by its simplices.

A **triangulation** of $X$ is a complex $K$ and a homeomorphism
$|K|\to X$. It is **finite** if $K$ has only finitely many faces.

## Stars and links

The **open star** of a face $s$ consists of points with positive
weights at all vertices of $s$. Its closure, the **closed star**, is
the union of the closed simplices containing $s$. Indeed, each such
simplex is the closure of its relative interior, and their union is
closed since it meets each closed simplex in a finite union of faces.

The **link** of $s$ consists of the nonempty faces $u$ disjoint from
$s$ for which $u\cup s$ is a face. For a vertex $v$, the **deletion**
of $v$ consists of the faces omitting $v$. Its realisation meets the
closed star of $v$ precisely in the realisation of the link of $v$.
The closed star is the realisation of the simplicial cone on this
link, obtained by adding the vertex $v$ and joining it to every simplex
of the link. The cone on the empty complex is a point.

## Subdivision

In the **barycentric subdivision** the vertices are the faces of $K$,
and the simplices are the nonempty finite chains under inclusion.
Send each new vertex to the barycentre of its face (equal weights on
the vertices) and extend affinely on each chain. This gives a
homeomorphism onto $|K|$.

Indeed, if the distinct positive weights at a point are
$a_1>\dots>a_m>0$, put $a_{m+1}=0$ and let $s_i$ be the face of
vertices of weight at least $a_i$. Give the barycentre of $s_i$
coefficient $c_i=|s_i|(a_i-a_{i+1})$. A vertex first appearing in
$s_i$ receives weight $\sum_{j=i}^m c_j/|s_j|=a_i$. This recovers the
point and shows that the coefficients sum to one. Conversely, in any
increasing chain with positive coefficients these sums strictly decrease
with $i$. Each step introduces a vertex. Thus the faces have to be the
successive upper level sets $s_i$, and taking differences recovers
the $c_i$.

The map is continuous on each simplex, and its
restriction over each old closed simplex is a continuous bijection
from a finite union of compact simplices to a Hausdorff space. The
weak topology therefore gives continuity in both directions. $\blacksquare$
