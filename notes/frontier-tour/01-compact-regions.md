# What one compact neighbourhood gives

The triple sample with seed 61172 suggested replacing Hausdorffness
by R₁ or by Hausdorffness just on compact subspaces in the category
theorem. I wanted to find out exactly where the separation was needed.

Start inside the interior of a compact set $K$. Shrink open sets so
that at each step the **relative** closure in $K$ fits inside the
preceding open set and the next dense open set. Compactness supplies
a point in all the dense open sets. The same argument gives more.
The intersection of the relative closures is compact and the shrinking
open sets form a countable neighbourhood base of this intersection in
the whole space. We never need $K$ itself to be closed.

Quasi-regularity gives the shrinking directly. In the other two
cases the compact subspace is regular, and working in its interior
takes us back to the ambient space. Starting with a compact
neighbourhood at every point lets us meet a prescribed nonempty open
set as well, giving the Baire property.

1. [`quasi-regular ~nowhere-locally-compact ~has-compact-set-of-countable-character`](../../content/theorems/quasi-regular-compact-neighbourhood-implies-compact-countable-character.md)
2. [`r1 ~nowhere-locally-compact ~has-compact-set-of-countable-character`](../../content/theorems/r1-compact-neighbourhood-implies-compact-countable-character.md)
3. [`k1-hausdorff ~nowhere-locally-compact ~has-compact-set-of-countable-character`](../../content/theorems/k1-hausdorff-compact-neighbourhood-implies-compact-countable-character.md)
4. [`quasi-regular ~nowhere-locally-compact ~second-category`](../../content/theorems/quasi-regular-compact-neighbourhood-implies-second-category.md)
5. [`r1 ~nowhere-locally-compact ~second-category`](../../content/theorems/r1-compact-neighbourhood-implies-second-category.md)
6. [`k1-hausdorff ~nowhere-locally-compact ~second-category`](../../content/theorems/k1-hausdorff-compact-neighbourhood-implies-second-category.md)
7. [`quasi-regular weakly-locally-compact ~baire`](../../content/theorems/weakly-locally-compact-quasi-regular-implies-baire.md)

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
