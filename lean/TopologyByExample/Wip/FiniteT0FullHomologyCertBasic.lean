/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DismantleCode

/-!
# Chains of a poset code, formal sums and their kernel checks

This file sets up the computations behind the homology certificates of
`TopologyByExample.Wip.FiniteT0FullHomologyCertHodge`. A chain of the order complex of a poset
code is written as a *tuple*: the list of its labels from the top down. Its mask (`tmask`) is the
set of its labels as a bit mask, and a tuple is *valid* (`validT`) when its labels decrease and
each lies below the previous one in the order of the code, so that it lists a chain of the poset.

* `faces`: the faces of a tuple with the signs of the boundary of the order complex, as a formal
  sum of masks.
* `allTuples`: every valid tuple, in a fixed order.
* `Tree`: binary trees keyed by masks, used as lookup tables and to add up formal sums
  (`isZero`). Keys are compared through `scr`, a residue that scatters masks; the specifications
  of the lookups do not depend on the shape of the tree.
* `Block`, `Cert`, `Cert.ok`: the certificates and their checks; their meaning is in
  `TopologyByExample.Wip.FiniteT0FullHomologyCertHodge`.
* `fieldsOf`, `readSums`, `certOf`: the decoding of certificate data packed into limbs of 19
  sixteen-bit fields, as written by `tools/finite_t0_homology_certificates.py`. The soundness
  theorems hold for any decoded data, so the decoders carry no specification.

Everything is written for `decide +kernel`: lists and trees are traversed with their recursors
(the kernel unfolds a recursor much faster than a structural recursion compiled through
`brecOn`), and masks are numerals. The `l…` list functions are the recursor versions of the
usual ones (`lmap_eq` and so on).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

/-! ### Lists by their recursor -/

section Lists

variable {α β : Type*}

/-- `List.map` by the recursor. -/
def lmap (f : α → β) (l : List α) : List β := l.rec [] fun a _ ih ↦ f a :: ih

/-- `List.append` by the recursor. -/
def lapp (l₁ l₂ : List α) : List α := l₁.rec l₂ fun a _ ih ↦ a :: ih

/-- `List.flatMap` by the recursor. -/
def lbind (f : α → List β) (l : List α) : List β := l.rec [] fun a _ ih ↦ lapp (f a) ih

/-- `List.all` by the recursor. -/
def lall (p : α → Bool) (l : List α) : Bool := l.rec true fun a _ ih ↦ p a && ih

/-- `List.filter` by the recursor. -/
def lfilter (p : α → Bool) (l : List α) : List α :=
  l.rec [] fun a _ ih ↦ bif p a then a :: ih else ih

/-- `List.length` by the recursor. -/
def llen (l : List α) : ℕ := l.rec 0 fun _ _ ih ↦ ih + 1

@[simp] theorem lmap_eq (f : α → β) (l : List α) : lmap f l = l.map f := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lmap, ← ih]

@[simp] theorem lapp_eq (l₁ l₂ : List α) : lapp l₁ l₂ = l₁ ++ l₂ := by
  induction l₁ with
  | nil => rfl
  | cons a l ih => simp [lapp, ← ih]

@[simp] theorem lbind_eq (f : α → List β) (l : List α) : lbind f l = l.flatMap f := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lbind, ← ih]

@[simp] theorem lall_eq (p : α → Bool) (l : List α) : lall p l = l.all p := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lall, ← ih]

@[simp] theorem lfilter_eq (p : α → Bool) (l : List α) : lfilter p l = l.filter p := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [lfilter, List.filter_cons] at ih ⊢
    rw [← ih]
    cases p a <;> rfl

@[simp] theorem llen_eq (l : List α) : llen l = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [llen, ← ih]

end Lists

/-- The sign `(-1) ^ n`, by the parity of `n`. -/
def sgn (n : ℕ) : ℤ := bif Nat.beq (n % 2) 0 then 1 else -1

theorem sgn_eq (n : ℕ) : sgn n = (-1) ^ n := by
  rcases Nat.even_or_odd n with h | h
  · rw [sgn, Nat.even_iff.mp h, h.neg_one_pow]
    rfl
  · rw [sgn, Nat.odd_iff.mp h, h.neg_one_pow]
    rfl

/-- Whether an integer is zero. -/
def isz : ℤ → Bool
  | .ofNat n => Nat.beq n 0
  | .negSucc _ => false

@[simp] theorem isz_iff (v : ℤ) : isz v = true ↔ v = 0 := by
  cases v with
  | ofNat n => simp [isz]
  | negSucc n => simp [isz]

/-! ### Tuples -/

/-- The mask of a tuple: the set of its labels. -/
def tmask (l : List ℕ) : ℕ := l.rec 0 fun a _ ih ↦ 2 ^ a ||| ih

/-- `validFrom c l ok` checks that `ok` holds for the first label of `l` and that each later
label is smaller than the one before and lies below it in the order of `c`. -/
def validFrom (c : Code) (l : List ℕ) : (ℕ → Bool) → Bool :=
  l.rec (fun _ ↦ true) fun a _ ih ok ↦ ok a && ih fun b ↦ Nat.blt b a && bit (c.row a) b

/-- A tuple is valid for `c` when its labels are those of points of `c`, decrease, and each lies
below the previous one in the order of `c`. -/
def validT (c : Code) (l : List ℕ) : Bool := validFrom c l fun a ↦ Nat.blt a c.n

/-- The faces of a tuple, as a formal sum of masks: removing the label at position `i` from the
bottom carries the sign `(-1) ^ i`. -/
def faces (l : List ℕ) : List (ℕ × ℤ) :=
  l.rec [] fun a t ih ↦ (tmask t, sgn (llen t)) :: lmap (fun p ↦ (p.1 ||| 2 ^ a, p.2)) ih

/-- Whether the tuple `t` may be extended by a point whose down mask is `row`: `t` is empty or its
top lies below that point. -/
def extendable (row : ℕ) (t : List ℕ) : Bool := t.casesOn true fun b _ ↦ bit row b

/-- Add the point `i` with down mask `row` on top of every extendable tuple of `acc`, keeping
`acc`. -/
def extendAll (i row : ℕ) (acc : List (List ℕ)) : List (List ℕ) :=
  lapp acc (lmap (i :: ·) (lfilter (extendable row) acc))

/-- Process the points of a list of down masks, the first one labelled `i`. -/
def tuplesAux (rows : List ℕ) : ℕ → List (List ℕ) → List (List ℕ) :=
  rows.rec (fun _ acc ↦ acc) fun r _ ih i acc ↦ ih (i + 1) (extendAll i r acc)

/-- Store the possible tails of a chain together with its largest label. -/
abbrev ChainBlock := ℕ × List (List ℕ)

/-- Scan the blocks from largest to smallest, collecting the selected chains
in increasing order. -/
def collectChains (p : ℕ → Bool) (bs : List ChainBlock) : List (List ℕ) → List (List ℕ) :=
  bs.rec (fun acc ↦ acc) fun b _ ih acc ↦
    ih (bif p b.1 then lapp (lmap (b.1 :: ·) b.2) acc else acc)

/-- Compute each block by testing the new row against the labels of the existing blocks. -/
def chainBlocks (rows : List ℕ) : ℕ → List ChainBlock → List (List ℕ) :=
  rows.rec (fun _ bs ↦ [] :: collectChains (fun _ ↦ true) bs [])
    fun r _ ih i bs ↦ ih (i + 1) ((i, [] :: collectChains (bit r) bs []) :: bs)

/-- Every valid tuple of `c` (the empty one included). -/
def allTuples (c : Code) : List (List ℕ) := chainBlocks c.rows 0 []

/-- The valid tuples of `c` with `L` labels: the chains with `L` points. -/
def levelTuples (c : Code) (L : ℕ) : List (List ℕ) :=
  lfilter (fun t ↦ Nat.beq (llen t) L) (allTuples c)

/-! ### Trees keyed by masks -/

/-- The residue by which keys are compared, to scatter masks over a tree. -/
def scr (m : ℕ) : ℕ := m % 4294967291

/-- A binary tree with a mask, its residue `scr` and a value at each node. -/
inductive Tree (α : Type) where
  /-- The empty tree. -/
  | leaf : Tree α
  /-- A node with key `key`, residue `skey` and value `val`. -/
  | node (l : Tree α) (key skey : ℕ) (val : α) (r : Tree α) : Tree α

namespace Tree

variable {α : Type}

/-- `find`, compiled by structural recursion (the code generator does not handle `Tree.rec`). -/
def findImpl (m sm : ℕ) : Tree α → Option α
  | leaf => none
  | node l k sk v r =>
    bif Nat.beq m k then some v else bif Nat.blt sm sk then findImpl m sm l else findImpl m sm r

/-- `insertWith`, compiled by structural recursion. -/
def insertWithImpl (f : α → α → α) (m sm : ℕ) (a : α) : Tree α → Tree α
  | leaf => node leaf m sm a leaf
  | node l k sk v r => bif Nat.beq m k then node l k sk (f v a) r else
      bif Nat.blt sm sk then node (insertWithImpl f m sm a l) k sk v r
      else node l k sk v (insertWithImpl f m sm a r)

/-- `all`, compiled by structural recursion. -/
def allImpl (p : α → Bool) : Tree α → Bool
  | leaf => true
  | node l _ _ v r => allImpl p l && p v && allImpl p r

/-- The value at the key `m`, of residue `sm`, if any. -/
@[implemented_by findImpl]
def find (m sm : ℕ) (t : Tree α) : Option α :=
  t.rec none fun _ k sk v _ ihl ihr ↦
    bif Nat.beq m k then some v else bif Nat.blt sm sk then ihl else ihr

/-- Insert the value `a` at the key `m` of residue `sm`, combining it with `f` with any value
already there. -/
@[implemented_by insertWithImpl]
def insertWith (f : α → α → α) (m sm : ℕ) (a : α) (t : Tree α) : Tree α :=
  t.rec (node leaf m sm a leaf) fun l k sk v r ihl ihr ↦
    bif Nat.beq m k then node l k sk (f v a) r else
      bif Nat.blt sm sk then node ihl k sk v r else node l k sk v ihr

/-- Whether every value satisfies `p`. -/
@[implemented_by allImpl]
def all (p : α → Bool) (t : Tree α) : Bool :=
  t.rec true fun _ _ _ v _ ihl ihr ↦ ihl && p v && ihr

/-- The sum of `g key value` over the nodes. -/
def sum {M : Type*} [AddCommMonoid M] (g : ℕ → α → M) : Tree α → M
  | leaf => 0
  | node l k _ v r => sum g l + g k v + sum g r

end Tree

/-- Add a formal sum of masks into a tree of coefficients. -/
def addInto (s : List (ℕ × ℤ)) : Tree ℤ → Tree ℤ :=
  s.rec (fun t ↦ t) fun p _ ih t ↦ ih (t.insertWith (· + ·) p.1 (scr p.1) p.2)

/-- Whether a formal sum of masks vanishes: every mask has total coefficient `0`. -/
def isZero (s : List (ℕ × ℤ)) : Bool := (addInto s .leaf).all isz

/-! ### The checks -/

/-- The masks and coefficients of a formal sum of tuples. -/
def masks (s : List (List ℕ × ℤ)) : List (ℕ × ℤ) := lmap (fun p ↦ (tmask p.1, p.2)) s

/-- The boundary of a formal sum of tuples, as a formal sum of masks. -/
def bdTerms (s : List (List ℕ × ℤ)) : List (ℕ × ℤ) :=
  lbind (fun p ↦ lmap (fun q ↦ (q.1, p.2 * q.2)) (faces p.1)) s

/-- A formal sum of masks scaled by `v`. -/
def scale (v : ℤ) (s : List (ℕ × ℤ)) : List (ℕ × ℤ) := lmap (fun p ↦ (p.1, v * p.2)) s

/-- Whether every tuple of a formal sum is valid with `p` labels. -/
def validSum (c : Code) (p : ℕ) (s : List (List ℕ × ℤ)) : Bool :=
  lall (fun q ↦ validT c q.1 && Nat.beq (llen q.1) p) s

/-- The value of a cochain, a function of masks, on a formal sum of masks. -/
def pairing (φ : ℕ → ℤ) (s : List (ℕ × ℤ)) : ℤ := s.rec 0 fun p _ ih ↦ p.2 * φ p.1 + ih

/-- A cell of the reduced complex: a cycle `z` (tuples) and a cochain `φ` (a function of masks).
-/
structure Cell where
  /-- The cycle `ι c`. -/
  z : List (List ℕ × ℤ)
  /-- The cochain `π_c`. -/
  φ : ℕ → ℤ

/-- A block of the reduced complex: a free cell `a` with `L` points, or a pair of cells `a` with
`L` points and `b` with `L + 1` points with `∂ b = v a`. -/
inductive Block where
  /-- A free cell. -/
  | free (L : ℕ) (a : Cell) : Block
  /-- A pair `∂ b = v a`. -/
  | pair (L : ℕ) (v : ℤ) (a b : Cell) : Block

/-- The cells of a block with `L` points. -/
def Block.cellsAt (L : ℕ) : Block → List Cell
  | .free M a => bif Nat.beq M L then [a] else []
  | .pair M _ a b => bif Nat.beq M L then [a] else bif Nat.beq (M + 1) L then [b] else []

/-- The terms of the identity `σ = ∂ H σ + H ∂ σ + Σ φ(σ) z` at the chain `σ` with `L` points,
moved to one side. -/
def rowTerms (H : ℕ → ℕ → List (List ℕ × ℤ)) (cls : List Cell) (L : ℕ) (σ : List ℕ) :
    List (ℕ × ℤ) :=
  (tmask σ, 1) :: lapp (scale (-1) (bdTerms (H L (tmask σ))))
    (lapp (lbind (fun q ↦ scale (-q.2) (masks (H (L - 1) q.1))) (faces σ))
      (lbind (fun a ↦ scale (-a.φ (tmask σ)) (masks a.z)) cls))

/-- The identity at the chain `σ`, and the validity of the tuples of `H σ`. -/
def rowOK (c : Code) (H : ℕ → ℕ → List (List ℕ × ℤ)) (cls : List Cell) (L : ℕ)
    (σ : List ℕ) : Bool :=
  validSum c (L + 1) (H L (tmask σ)) && isZero (rowTerms H cls L σ)

/-- The identity on every chain with `L` points. -/
def identityOK (c : Code) (H : ℕ → ℕ → List (List ℕ × ℤ)) (blocks : List Block) (L : ℕ) :
    Bool :=
  lall (rowOK c H (lbind (Block.cellsAt L) blocks) L) (levelTuples c L)

/-- `φ ∘ ∂ = v ψ` on the chains with `L + 1` points. -/
def cochainOK (c : Code) (φ : ℕ → ℤ) (v : ℤ) (ψ : ℕ → ℤ) (L : ℕ) : Bool :=
  lall (fun ρ ↦ isz (pairing φ (faces ρ) - v * ψ (tmask ρ))) (levelTuples c (L + 1))

/-- `∂ z = v w`, the tuples of `z` being valid with `L` points. -/
def chainOK (c : Code) (z : List (List ℕ × ℤ)) (v : ℤ) (w : List (List ℕ × ℤ)) (L : ℕ) :
    Bool :=
  validSum c L z && isZero (lapp (bdTerms z) (scale (-v) (masks w)))

/-- The relations of a block: for a free cell `∂ z = 0`, `φ ∘ ∂ = 0`; for a pair `∂ b = v a`,
`∂ z_a = 0`, `∂ z_b = v z_a`, `φ_a ∘ ∂ = v φ_b`, `φ_b ∘ ∂ = 0` and `v ≠ 0`; and `φ(z) = 1` for
the cells `a`. -/
def Block.ok (c : Code) : Block → Bool
  | .free L a => chainOK c a.z 0 [] L && cochainOK c a.φ 0 (fun _ ↦ 0) L &&
      isz (pairing a.φ (masks a.z) - 1)
  | .pair L v a b => !isz v && chainOK c a.z 0 [] L && chainOK c b.z v a.z (L + 1) &&
      cochainOK c a.φ v b.φ L && cochainOK c b.φ 0 (fun _ ↦ 0) (L + 1) &&
      isz (pairing a.φ (masks a.z) - 1)

/-- A certificate: the homotopy `H` (by level and mask) and the blocks of the reduced complex. -/
structure Cert where
  /-- The homotopy. -/
  H : ℕ → ℕ → List (List ℕ × ℤ)
  /-- The blocks. -/
  blocks : List Block

/-- The chains have fewer than `T` points. -/
def topOK (c : Code) (T : ℕ) : Bool := lall (fun t ↦ Nat.blt (llen t) T) (allTuples c)

/-- All the checks of a certificate, the chains having fewer than `T` points. -/
def Cert.ok (c : Code) (C : Cert) (T : ℕ) : Bool :=
  topOK c T && lall (identityOK c C.H C.blocks) (List.range T) && lall (Block.ok c) C.blocks

/-! ### Decoding certificate data -/

/-- A table of values keyed by masks, from a list of tuples and a list of values in the same
order. -/
def tableAux {α : Type} (ts : List (List ℕ)) : List α → Tree α → Tree α :=
  ts.rec (fun _ t ↦ t) fun a _ ih vs t ↦ vs.casesOn t fun v vs ↦
    ih vs (t.insertWith (fun _ b ↦ b) (tmask a) (scr (tmask a)) v)

/-- A table of values keyed by the masks of a list of tuples. -/
def tableOf {α : Type} (ts : List (List ℕ)) (vs : List α) : Tree α := tableAux ts vs .leaf

/-- The value of a table at a mask, `d` when absent. -/
def lookup {α : Type} (d : α) (t : Tree α) (m : ℕ) : α := (t.find m (scr m)).getD d

/-- The `k` sixteen-bit fields of `w`, least significant first. -/
def limbFields (k : ℕ) : ℕ → List ℕ := k.rec (fun _ ↦ []) fun _ ih w ↦ w % 65536 :: ih (w / 65536)

/-- The fields of a list of limbs of 19 fields each. -/
def fieldsOf (limbs : List ℕ) : List ℕ := lbind (limbFields 19) limbs

/-- The integer of a zigzag field: `2 v` for `v ≥ 0`, `-2 v - 1` for `v < 0`. -/
def unzig (z : ℕ) : ℤ := bif Nat.beq (z % 2) 0 then ((z / 2 : ℕ) : ℤ) else -((z / 2 : ℕ) : ℤ) - 1

/-- Read `p` fields as a tuple. -/
def readTuple (p : ℕ) : List ℕ → List ℕ × List ℕ :=
  p.rec (fun fs ↦ ([], fs)) fun _ ih fs ↦ fs.casesOn ([], []) fun f fs ↦
    (ih fs).casesOn fun t rest ↦ (f :: t, rest)

/-- Read `k` terms of a formal sum of tuples with `p` labels: per term, the labels and a zigzag
coefficient. -/
def readTerms (p k : ℕ) : List ℕ → List (List ℕ × ℤ) × List ℕ :=
  k.rec (fun fs ↦ ([], fs)) fun _ ih fs ↦ (readTuple p fs).casesOn fun t rest ↦
    rest.casesOn ([], []) fun z rest ↦ (ih rest).casesOn fun s rest ↦ ((t, unzig z) :: s, rest)

/-- Read one formal sum of tuples with `p` labels: its number of terms, then the terms. -/
def readSum (p : ℕ) (fs : List ℕ) : List (List ℕ × ℤ) × List ℕ :=
  fs.casesOn ([], []) fun k fs ↦ readTerms p k fs

/-- Read `k` formal sums of tuples with `p` labels. -/
def readSums (p k : ℕ) : List ℕ → List (List (List ℕ × ℤ)) :=
  k.rec (fun _ ↦ []) fun _ ih fs ↦ (readSum p fs).casesOn fun s rest ↦ s :: ih rest

/-- The table of a stream of formal sums of `(L + 1)`-label tuples, one for each chain with `L`
points of `c`, in the order of `levelTuples`. -/
def sumTable (c : Code) (L : ℕ) (limbs : List ℕ) : Tree (List (List ℕ × ℤ)) :=
  tableOf (levelTuples c L) (readSums (L + 1) (llen (levelTuples c L)) (fieldsOf limbs))

/-- The cochain of a formal sum of tuples, as a function of masks. -/
def cochainOf (s : List (List ℕ × ℤ)) : ℕ → ℤ :=
  lookup 0 (tableOf (lmap (·.1) s) (lmap (·.2) s))

/-- Read a cell whose tuples have `p` labels: its cycle, then its cochain. -/
def readCell (p : ℕ) (fs : List ℕ) : Cell × List ℕ :=
  (readSum p fs).casesOn fun z rest ↦ (readSum p rest).casesOn fun φ rest ↦
    (⟨z, cochainOf φ⟩, rest)

/-- Read `k` blocks: per block its kind (`0` free, `1` pair), level, for a pair the zigzag of
`v`, then its cells. -/
def readBlocks (k : ℕ) : List ℕ → List Block :=
  k.rec (fun _ ↦ []) fun _ ih fs ↦ fs.casesOn [] fun kind fs ↦ fs.casesOn [] fun L fs ↦
    bif Nat.beq kind 0 then (readCell L fs).casesOn fun a rest ↦ .free L a :: ih rest
    else fs.casesOn [] fun v fs ↦ (readCell L fs).casesOn fun a rest ↦
      (readCell (L + 1) rest).casesOn fun b rest ↦ .pair L (unzig v) a b :: ih rest

/-- The blocks of certificate data: their number, then the blocks. -/
def blocksOf (limbs : List ℕ) : List Block :=
  (fieldsOf limbs).casesOn [] fun k fs ↦ readBlocks k fs

/-- The certificate of homotopy data by level and block data. -/
def certOf (c : Code) (hData : ℕ → List ℕ) (bData : List ℕ) : Cert where
  H L := lookup [] (sumTable c L (hData L))
  blocks := blocksOf bData

end TopologyByExample.FinitePoset.HomologyCert
