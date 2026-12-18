/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart04
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertBasic
section _Consolidated_001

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
  | cons a l ih => simp only [lmap, List.map_cons, ← ih]

@[simp] theorem lapp_eq (l₁ l₂ : List α) : lapp l₁ l₂ = l₁ ++ l₂ := by
  induction l₁ with
  | nil => rfl
  | cons a l ih => simp only [lapp, List.cons_append, ← ih]

@[simp] theorem lbind_eq (f : α → List β) (l : List α) : lbind f l = l.flatMap f := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [lbind, lapp_eq, List.flatMap_cons, ← ih]

@[simp] theorem lall_eq (p : α → Bool) (l : List α) : lall p l = l.all p := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [lall, List.all_cons, ← ih]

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
  | ofNat n => simp only [isz, Nat.beq_eq, Int.ofNat_eq_natCast, Int.natCast_eq_zero]
  | negSucc n => simp only [isz, Bool.false_eq_true, Int.negSucc_ne_zero]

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

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertExampleData
section _Consolidated_002

/-!
# Certificate data for the worked examples

Generated by `uv run tools/finite_t0_homology_certificates.py --examples`; do not edit by hand.
The certificates are checked, and their consequences drawn, in
`TopologyByExample.Wip.FiniteT0FullHomologyCertExamples`.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert.Examples


namespace Circle

/-- The four-point circle. -/
def code : Code := ⟨[
  1,
  2,
  7,
  11], by decide +kernel⟩

/-- The homotopy on the chains with 0 points. -/
def h0 : List ℕ := [
  8590065665]

/-- The homotopy on the chains with 1 point. -/
def h1 : List ℕ := [
  3533694130790903354259237842830703906570493909896557998914300695917232129]

/-- The homotopy on the chains with 2 points. -/
def h2 : List ℕ := [
  0]

/-- The homotopy data by level. -/
def hData : ℕ → List ℕ
  | 0 => h0
  | 1 => h1
  | 2 => h2
  | _ => []

/-- The blocks of the reduced complex. -/
def blockData : List ℕ := [
  497346002176663035376339018585117312255302599483615037480543817629803281792903229210625,
  2]

/-- The certificate. -/
def cert : Cert := certOf code hData blockData

/-- The chains have fewer than 3 points. -/
def top : ℕ := 3

end Circle

namespace ProjectivePlane

/-- The face poset of the six-vertex projective plane. -/
def code : Code := ⟨[
  1,
  2,
  4,
  8,
  16,
  32,
  67,
  133,
  262,
  521,
  1034,
  2060,
  4113,
  8210,
  16404,
  32792,
  65569,
  131106,
  262180,
  524328,
  1048624,
  2097607,
  4195915,
  8409237,
  16819226,
  33605660,
  67502374,
  134808105,
  269223980,
  537989169,
  1074929714], by decide +kernel⟩

/-- The homotopy on the chains with 0 points. -/
def h0 : List ℕ := [
  8591310849]

/-- The homotopy on the chains with 1 point. -/
def h1 : List ℕ := [
  994646475367001014378794212914290271011323148873571629304170986243051800667413204500481,
  497520538834947174414688593949492083531026083564175587282189786355936975268227561226262,
  159359904943426612550439006994907324521375357902462730271390968047710730312400633858,
  10443810730372410013826660677223919891473987321128555712437312712214200257427263026757633,
  1491977299169265891604534164989643000903068965835848134773468727777131905124973003472898,
  497429478778051822866359669388123771786307197006760084529498860505719260956437390622741,
  7957376673647897386051615869583469320796661029599204258979470400689000031237333977464835,
  12930419323871011236836265801704738445980698931252026667491138952320829063247753382133761,
  994646475482793103616110408350415459515630079893950010786112362460672328235797088108562,
  10443803141937824177839145398279982088055918386665128431960714078336665804458313239494679,
  994661652815097795653029250809174558412302235029973490137108557524330099031861742338048,
  12433088499026647593009572829157541557016400109495375454013424780672627523744794383024130,
  14422381444897381873745943053418416963445425623741069198459625415308668173158552432672770,
  53925241412425721370542817360876975428978184367630310535382037561348]

/-- The homotopy on the chains with 2 points. -/
def h2 : List ℕ := [
  994699595103730722474672225987719657414862340983064268425327842216410548929101150093313,
  4476076075911801050921921829294585665339830510186138479454946174405385368822949894750210,
  497330825654938305022807717663537109254274844957713925720595533031968208572307784990723,
  994669239744411207387372712437367243341868439281277056916536875937788029245763181215766,
  45533733832518351020429646398341849980361537462532123974768704965337689017760022529,
  2984106366682437590923410555846360070476258606105298320539626600345716195796836215488514,
  11438449614757409830106323289931080150231096225109823097502750907148244492872619103748097,
  994676828526353875769124015474610548736088984702807217918456093655041192794116967235598,
  1492083540379567775666711141726650587726351515733855461172030929196445648495725348061208,
  11438449614525825651631691310472631713983081284096822479310748232062684055215346028183553,
  2984098778247869423406543060795935009691415688415180770261564717375260329559161019957255,
  11935772851282993862013256121993587474514914588908953894578951191715297655962136918163457,
  497368770143585590358254052087568806195839509882685810904246829997019007121954523119626,
  4973399312437378015629320522241543807620867772493441731287733789097334255663563358404609,
  11438442026207061941281593870862007237715156231605919999445868421945782616183282314838017,
  994661651541427218372098377684900206770958453541521007160701824643927179660290995519502,
  10443947324394669056006878717876373177070897909890106122509536220114435965555652562911257,
  994661651194050950660149791376524449770631970260013133487692433146393553958331463303176,
  2486752778966013919423423423064616984400233612641814199587996873304952799984167959592985,
  9449346382877262612843288071631890731466702194089050529199403416754560673824536484577282,
  13925058208603378487293512544739896979004830632048640706304452343788679321284845676593157,
  10443825907588913782202229678719855933115508490089806463218430185457059993651642393362451,
  994661652004597342141467579676284239422730573968218223634531538303037291504331963564040,
  13427742560164975754055189646503454093457366224108597524254409158833036688888880860626945,
  68299500670040909593774510788267833139287245392685159384233325739438230484933607433,
  3978783193703453669151894485955484148039781523238949654859157397824338499369816131239937,
  13427734971961991765012954953607262213913848363964286234248937854455295832093697568276482,
  497361181245895003969724672472265002739939600277043377667491772065705748801895341948947,
  10443803141822046223351399001808350953295433359571569827501337762155754162786846750474268,
  497353592000773377556319506071175896909381684004574436748591614951996209011753018851336,
  994783069736655759804337343247090648598827709989945931059504939629515628468731269283865,
  7957376673532105296517750956607139263572582759366211879885787370736344718016019003211777,
  13925065796922142197643609572974381454507368997945469228632961729041308112110520182636549,
  497323237799342951621977116709496121770124331923478123510771043956689533907860692533266,
  3533828937517809235017713040247395780025864505550579754525701638718226461,
  2984106366798229680160726751276208061437900388966679261946581782448313577064057379225600,
  53122284162738651182171468823915529495281952803023095748331537942306757856913850369,
  497323237220368370658875855523317557305681450612188784191797213237706188362736922329089,
  45533849589270620083167647138379321802432729815276455606056119176196329665028620311,
  4973414489538098529245527689964849475228161653796861965591575461531460847982694972653569,
  497338414321088884167242413857129046289144956802634369430738124196269574160154638745603,
  53122515743383512568959448248083749973308032972045003361400419104589505053975773206,
  4973414489538098529245527689964849571014978986764984428384316311686178734657854296752129,
  12433088499258219404120910651337092837992500511183593173624721390876787114842735090139139,
  45533849589270620083167647138379321802432729815266071170800210529454037410559229967,
  10443848673008401539296493444280380176341771959195281753329889514024922410644825770950657,
  497338415131637042522586161343063960109925461032849584747458997119725855215995204927495,
  10443803141706252367267008566336691297217430683144846141705172500482593566187781159256087,
  994661651541427218345138019635333039159884394165881152423983211227278700721142050717703,
  4973399312321585926392004326824249924347566545404347813219845743240082062095378153799690,
  12433088499142429081703699287636977515096686293815088809625340642766383160203157600075777,
  3978783193819245758389210681385332138998500213622687991114757324423052341033051332214799,
  68299500675341396864925188541959281102879849685532048611627700223206268456119894018,
  10443803141822046223351395299416819783049403963397229579463962015173106614134462733484033,
  497346003334624565258950411014192299554543195043483843676163130998707739309236304347144,
  68300079632254024123483807203411470609826461883232878000157895363497805650795692058,
  5470768080033535876054353229830154081940765651034833820593804750317370428949378287468546,
  994661650499287814854821739085096116276047949977360127787858074048103684245666968764419,
  497338414784269609045961467019107520076316284992018037967674609206628949187496078016534,
  12433088499026624624456049803509093132584391866302084308585606065613559793831843557081090,
  994684417655678112404017417183275844888784619612466458657166784305015663837082523140107,
  10443803141822046223351390362896870526128102002242555776671421502710680204436478777557020,
  497338415594810700013045278196614039115479936620559233949501020999757425311367301300232,
  5470745314382456872584945809185402438543596947918965628057146201852876418959458184134684,
  13925058208371781940889426293832585793118335560414752828765287073938594526776959900450819,
  1989384011601442004400967724727761871131181322016248533174682044207793130330465774010387,
  994669239512821728371545163728898628532284410986884289940317399655123752934635240161282,
  497383947823264783287018706024496556239824920464282534738324000495614919115463388299287,
  4476114018779390890478671788339187182625891287463746167720901998589274838916675158016001,
  13925058208603380254113617376463353120022560843125376027711652194901320654454921405464579,
  497346004260966579671715597060956280117033943168387332870266806030036333879753502228491,
  2486737602212671440420149513355763828999067962428250161535485408165065828095314728517660,
  497353592000773377556319506071175896915227668251451386135428324840782894632117689516033,
  11935772850935603458931676652788771814465578493209016573720656153499668738494374492504091,
  53122284157438136950251371640923683843596778260411902205630831210853850053471174669,
  4973399312321585926499844113492852579307205909870139695751865722035203145230643056934914,
  11935772851398793018665791377627904917369005882397028389341281566640048109781860254613507,
  497353592348151412115334104873467827124609135421454490291501731969880284621175171121162,
  1989391600267596117347372998455648111948290563474956927974348696070569716985525877735449,
  14919704680959774580473608260770739291695087330409082509376292062486208634410399852527617,
  6465429729953827907188178363292515134353348754118050764088300496472961168881147845869585,
  994646473630155012787298568410514416421061286024577915661297321440372696633743278931969,
  1492045597280390224102964674190729440048977510099408114169776816325871850460592537534485,
  4973414489538103829894561400404024256487309448126711992342709551670343750156305768579074,
  12433088499258221170941015483060548979010230744560393092482703723808051907129200800301057,
  497353592927120692537239385289110094736572708203337306250816283142568626207649672855566,
  10384910653898782109307653772345374]

/-- The homotopy on the chains with 3 points. -/
def h3 : List ℕ := [
  0,
  0,
  0,
  0]

/-- The homotopy data by level. -/
def hData : ℕ → List ℕ
  | 0 => h0
  | 1 => h1
  | 2 => h2
  | 3 => h3
  | _ => []

/-- The blocks of the reduced complex. -/
def blockData : List ℕ := [
  994836186694377093536976655001634492640316383625890621516103636719222894702376716926977,
  2486760364621579013010393189968379570716085398370666587222026775932487629910888469299201,
  994669241712834320200043424486250189189861810421256627468224849662711060972079278194689,
  2984098778132077334169226865692496117429861578401213825470903482307247994794168443666460,
  10941126378347624954744085926840564811352241768663839279238508268443476765955409871765505,
  994654062527893304100496034984740545705507248299791891194922891559049060254201078087686,
  1989384010906689468977070552148673350663810675535226090152069578085780465417516885868566,
  6465384198767461989405803991167693868827202347627484101302628855779007582580568063672322,
  12433088499026629925105083925349516417332905630729559762799729541162439238007835039236097,
  497353592348153178962398883257797506203081182458364252731305600272601353179640337989643,
  994783069736655759885220885633796540696423804638372363894581626085026198864576534544410,
  7957376673647897385755067152036987350316657347982977371607714662728422836116890689601538,
  13925058208371781940889426705202447255438150487086795019081206225159841430944354268151813,
  994646474209129593750399418189166322077374969271137113195880789422539005796535639343122,
  2486767956414112467544724062121217826868156056192683128301254783971288573769188232658973,
  9946692384822341469664114859362136669458433076695844912350490733867355807198410004365313,
  2923114785193601596926833238578420261493460238340]

/-- The certificate. -/
def cert : Cert := certOf code hData blockData

/-- The chains have fewer than 4 points. -/
def top : ℕ := 4

end ProjectivePlane

end TopologyByExample.FinitePoset.HomologyCert.Examples

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertFast
section _Consolidated_003

/-!
# Fast checks of homology certificates

The checks of `TopologyByExample.Wip.FiniteT0FullHomologyCertBasic` key chains by their masks and
add formal sums up in binary trees; the kernel spends most of its time building those trees. The
format here refers to chains by *index*: the chains with `L` points are numbered in the order of
`levelTuples c L`, and every table is packed into a few natural numbers that the kernel reads with
shifts. A formal sum `Σ c_t e_{j_t}` of chains with `L` points is checked to vanish through the
single integer `Σ c_t 2 ^ (W j_t)` (`ev`): if it is `0` and `Σ |c_t| < 2 ^ W`, every coefficient
vanishes (the soundness file proves this "digits" argument).

A certificate `FCert` has a packing width `W` and one `FLevel` for each level `L < T`:

* `nl`: the number of chains with `L` points; `mt`: their masks, `c.n` bits each;
* `ft`: the faces of each chain, as `L` sixteen-bit indices of chains with `L - 1` points, in the
  order of `faces` (the label removed first is the top one);
* `hoff`, `hent`: the homotopy `h` on each chain, as a run of 32-bit entries (an index of a chain
  with `L + 1` points and a zigzag coefficient) between consecutive 32-bit offsets;
* `kh`, `kφ`: bounds for the `ℓ¹` norm of the rows of `h` and for the values of the cochains;
* the cells of the reduced complex at level `L`: the second cells `b` of the pairs `∂ b = v a` at
  level `L - 1`, in the order of those pairs, the free ones, and the first cells `a` of the pairs
  at level `L` (with `v`). A cell (`FCell`) has a cycle (indices and coefficients) and a cochain
  given by a bit mask of its support and a table of sixteen-bit zigzag values.

`FCert.ok` checks, level by level, that the tables describe the chains of `c` (`tuplesOK`), the
identity `σ = ∂ h σ + h ∂ σ + Σ_c φ_c(σ) z_c` at every chain (`fRowOK`, evaluated through `rowEv`),
the bound that makes the digits argument apply (`boundOK`), the cochain relations (`fCochainOK`) and
the cycle relations (`cellsOK`). Its soundness, `FCert.sound`, is proved in
`TopologyByExample.Wip.FiniteT0FullHomologyCertFastSound`: a certificate passing `FCert.ok` gives
a sound certificate (`Cert.Sound`) in the sense of
`TopologyByExample.Wip.FiniteT0FullHomologyCertHodge`.

Everything is written with recursors and the kernel's accelerated `Nat` operations, called
directly (`Nat.add`, `Nat.shiftRight`, ...) to spare the kernel the unfolding of instances.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

/-! ### Packed fields -/

/-- `2 ^ w`. -/
def pw (w : ℕ) : ℕ := Nat.pow 2 w

/-- The field `k` of width `w` of `T`. -/
def fld (w T k : ℕ) : ℕ := Nat.mod (Nat.shiftRight T (Nat.mul w k)) (pw w)

/-- The `n` lowest fields of width `w` of `x`, least significant first. -/
def fldList (w n : ℕ) : ℕ → List ℕ :=
  n.rec (fun _ ↦ []) fun _ ih x ↦ Nat.mod x (pw w) :: ih (Nat.shiftRight x w)

/-- The fields `s, …, s + n - 1` of width `w` of `T`. -/
def fldRange (w T s n : ℕ) : List ℕ :=
  fldList w n (Nat.mod (Nat.shiftRight T (Nat.mul w s)) (pw (Nat.mul w n)))

/-- A natural number from its limbs of 256 bits, least significant first (to keep the literals
of generated files short). -/
def ofLimbs (l : List ℕ) : ℕ := l.rec 0 fun a _ ih ↦ Nat.lor a (Nat.shiftLeft ih 256)

/-- Bit `j` of `m`. -/
def tb (m j : ℕ) : Bool := Nat.beq (Nat.land (Nat.shiftRight m j) 1) 1

/-- The integer of a zigzag code: `2 v` for `v ≥ 0`, `-2 v - 1` for `v < 0`. -/
def zz (z : ℕ) : ℤ :=
  bif Nat.beq (Nat.mod z 2) 0 then Int.ofNat (Nat.div z 2) else Int.negSucc (Nat.div z 2)

/-- The sign `(-1) ^ n`. -/
def sgnF (n : ℕ) : ℤ := bif Nat.beq (Nat.mod n 2) 0 then Int.ofNat 1 else Int.negSucc 0

/-- The labels of a list with alternating signs, the first one `s`. -/
def alt (l : List ℕ) : ℤ → List (ℕ × ℤ) :=
  l.rec (fun _ ↦ []) fun a _ ih s ↦ (a, s) :: ih (Int.neg s)

/-- An entry of the homotopy: the index in the low sixteen bits, a zigzag coefficient above. -/
def entry (e : ℕ) : ℕ × ℤ := (Nat.mod e 65536, zz (Nat.div e 65536))

/-- The element at position `i` of a list, `d` past its end. -/
def lget {α : Type} (d : α) (l : List α) : ℕ → α :=
  l.rec (fun _ ↦ d) fun a _ ih i ↦ i.casesOn a fun j ↦ ih j

/-- Whether `p` holds at `0, …, n - 1`. -/
def allBelow (n : ℕ) (p : ℕ → Bool) : Bool := n.rec true fun i ih ↦ p i && ih

/-- Whether `p i a` holds at every element `a` of a list, `i` its position counted from `s`. -/
def lallIdx {α : Type} (p : ℕ → α → Bool) (l : List α) (s : ℕ) : Bool :=
  l.rec (fun _ ↦ true) (fun a _ ih i ↦ p i a && ih (Nat.succ i)) s

/-- `List.zip` by the recursor. -/
def lzip {α β : Type} (l : List α) : List β → List (α × β) :=
  l.rec (fun _ ↦ []) fun a _ ih m ↦ m.casesOn [] fun b m ↦ (a, b) :: ih m

/-- The sum of a list of integers. -/
def isum (l : List ℤ) : ℤ := l.rec 0 fun a _ ih ↦ Int.add a ih

/-! ### Formal sums of indices -/

/-- `Σ c · f j` over a formal sum of indices. -/
def sfold (f : ℕ → ℤ) (s : List (ℕ × ℤ)) : ℤ :=
  s.rec 0 fun p _ ih ↦ Int.add (Int.mul p.2 (f p.1)) ih

/-- The basis vector `j` packed with width `W`: `2 ^ (W j)`. -/
def unitv (W j : ℕ) : ℤ := Int.ofNat (Nat.shiftLeft 1 (Nat.mul W j))

/-- A formal sum of indices packed with width `W`: `Σ c 2 ^ (W j)`. -/
def ev (W : ℕ) (s : List (ℕ × ℤ)) : ℤ := sfold (unitv W) s

/-- The `ℓ¹` norm of a formal sum: `Σ |c|`. -/
def l1 (s : List (ℕ × ℤ)) : ℕ := s.rec 0 fun p _ ih ↦ Nat.add (Int.natAbs p.2) ih

/-- Whether a formal sum of indices visibly vanishes: `ev W s = 0` with `ℓ¹` norm below `2 ^ W`. -/
def evZero (W : ℕ) (s : List (ℕ × ℤ)) : Bool := isz (ev W s) && Nat.blt (l1 s) (pw W)

/-! ### Certificates -/

/-- A cell of the reduced complex: its cycle (indices and coefficients) and its cochain (a bit
mask of its support and sixteen-bit zigzag values). -/
structure FCell where
  /-- The cycle. -/
  z : List (ℕ × ℤ)
  /-- The support of the cochain. -/
  supp : ℕ
  /-- The values of the cochain. -/
  vals : ℕ

/-- The value of the cochain of a cell at the chain with index `f`. -/
def FCell.φ (C : FCell) (f : ℕ) : ℤ := bif tb C.supp f then zz (fld 16 C.vals f) else 0

/-- The data of one level of a certificate (see the module docstring). -/
structure FLevel where
  /-- The number of chains. -/
  nl : ℕ
  /-- Their masks. -/
  mt : ℕ
  /-- Their faces. -/
  ft : ℕ
  /-- Offsets of the rows of the homotopy. -/
  hoff : ℕ
  /-- Entries of the homotopy. -/
  hent : ℕ
  /-- A bound for the `ℓ¹` norm of a row of the homotopy. -/
  kh : ℕ
  /-- A bound for the values of the cochains of the cells. -/
  kφ : ℕ
  /-- The free cells. -/
  frees : List FCell
  /-- The pairs `∂ b = v a` with `a` at this level: `v` and `a`. -/
  pairs : List (ℤ × FCell)
  /-- The cells `b` of the pairs at the level below, in their order. -/
  bcells : List FCell

/-- The empty level. -/
def FLevel.empty : FLevel := ⟨0, 0, 0, 0, 0, 0, 0, [], [], []⟩

/-- The cells of a level: the second cells of the pairs of the level below, the free ones, the
first cells of the pairs. -/
def FLevel.cells (lv : FLevel) : List FCell :=
  lapp lv.bcells (lapp lv.frees (lmap Prod.snd lv.pairs))

/-- A fast homology certificate: a packing width and the levels. -/
structure FCert where
  /-- The packing width of formal sums of chains. -/
  W : ℕ
  /-- The levels `0, …, T - 1`. -/
  levels : List FLevel

/-- The level `L` of a certificate (empty past the top). -/
def FCert.lvl (F : FCert) (L : ℕ) : FLevel := lget .empty F.levels L

/-! ### The faces, the homotopy and the identity, by index -/

/-- The faces of the chain `j` with `L` points (level data `lv`), with their signs. -/
def bdIdx (lv : FLevel) (L j : ℕ) : List (ℕ × ℤ) :=
  alt (fldRange 16 lv.ft (Nat.mul L j) L) (sgnF (L - 1))

/-- The homotopy on the chain `i` (level data `lv`). -/
def hrow (lv : FLevel) (i : ℕ) : List (ℕ × ℤ) :=
  lmap entry (fldRange 32 lv.hent (fld 32 lv.hoff i)
    (Nat.sub (fld 32 lv.hoff (Nat.succ i)) (fld 32 lv.hoff i)))

/-- The boundary of a formal sum of chains with `L + 1` points (data `lv` of that level). -/
def bdIdxTerms (lv : FLevel) (L : ℕ) (s : List (ℕ × ℤ)) : List (ℕ × ℤ) :=
  lbind (fun p ↦ lmap (fun q ↦ (q.1, p.2 * q.2)) (bdIdx lv (L + 1) p.1)) s

/-- The terms of the identity `σ = ∂ h σ + h ∂ σ + Σ_c φ_c(σ) z_c` at the chain `i` with `L`
points, moved to one side, for the data `lvP`, `lv`, `lvN` of levels `L - 1`, `L`, `L + 1`. -/
def rowIdx (lvP lv lvN : FLevel) (L i : ℕ) : List (ℕ × ℤ) :=
  (i, 1) :: lapp (scale (-1) (bdIdxTerms lvN L (hrow lv i)))
    (lapp (lbind (fun q ↦ scale (-q.2) (hrow lvP q.1)) (bdIdx lv L i))
      (lbind (fun C ↦ scale (-C.φ i) C.z) lv.cells))

/-- The packed value of `rowIdx`, computed without building its terms. -/
def rowEv (W : ℕ) (lvP lv lvN : FLevel) (L i : ℕ) : ℤ :=
  Int.sub (Int.sub (Int.sub (unitv W i)
    (sfold (fun j ↦ sfold (unitv W) (bdIdx lvN (L + 1) j)) (hrow lv i)))
    (sfold (fun f ↦ sfold (unitv W) (hrow lvP f)) (bdIdx lv L i)))
    (isum (lmap (fun C ↦ bif tb C.supp i then Int.mul (C.φ i) (sfold (unitv W) C.z) else 0)
      lv.cells))

/-- The checks at the chain `i` with `L` points: the identity, the bound `kh` on the row of `h`,
the indices of the row of `h`, and the bound `kφ` on the cochains. -/
def fRowOK (W : ℕ) (lvP lv lvN : FLevel) (L i : ℕ) : Bool :=
  isz (rowEv W lvP lv lvN L i) && Nat.ble (l1 (hrow lv i)) lv.kh &&
    lall (fun p ↦ Nat.blt p.1 lvN.nl) (hrow lv i) &&
    lall (fun C ↦ Nat.ble (Int.natAbs (C.φ i)) lv.kφ) lv.cells

/-- The bound that makes the digits argument apply to the identity at level `L`. -/
def boundOK (W : ℕ) (lvP lv : FLevel) (L : ℕ) : Bool :=
  Nat.blt (Nat.add (Nat.add (Nat.add 1 (Nat.mul (Nat.succ L) lv.kh)) (Nat.mul L lvP.kh))
    (Nat.mul lv.kφ (l1 (lbind FCell.z lv.cells)))) (pw W)

/-! ### Chains, faces and masks -/

/-- Whether two formal sums of masks agree term by term. -/
def eqTerms (s : List (ℕ × ℤ)) : List (ℕ × ℤ) → Bool :=
  s.rec (fun t ↦ t.casesOn true fun _ _ ↦ false) fun p _ ih t ↦
    t.casesOn false fun q t ↦ Nat.beq p.1 q.1 && isz (Int.sub p.2 q.2) && ih t

/-- The checks at the tuple `t`, the chain `i` with `L` points: its mask is entry `i` of `mt`,
larger than entry `i - 1`, and its faces are, with their signs, the masks of the chains listed by
`ft`, which are chains with `L - 1` points. -/
def tupleOK (n : ℕ) (lvP lv : FLevel) (L i : ℕ) (t : List ℕ) : Bool :=
  Nat.beq (tmask t) (fld n lv.mt i) &&
    (i.casesOn true fun i' ↦ Nat.blt (fld n lv.mt i') (fld n lv.mt i)) &&
    eqTerms (faces t) (lmap (fun q ↦ (fld n lvP.mt q.1, q.2)) (bdIdx lv L i)) &&
    lall (fun q ↦ Nat.blt q.1 lvP.nl) (bdIdx lv L i)

/-- The checks of the chains with `L` points. -/
def tuplesOK (c : Code) (lvP lv : FLevel) (L : ℕ) : Bool :=
  Nat.beq (llen (levelTuples c L)) lv.nl && lallIdx (tupleOK c.n lvP lv L) (levelTuples c L) 0

/-! ### Cochains and cycles of the cells -/

/-- The union of the supports of the cochains of a list of cells. -/
def suppUnion (l : List FCell) : ℕ := l.rec 0 fun C _ ih ↦ Nat.lor C.supp ih

/-- `φ ∘ ∂ = 0` at the chain with faces `fs`. -/
def cocycleAt (fs : List (ℕ × ℤ)) (C : FCell) : Bool := isz (sfold C.φ fs)

/-- The cochain relations at the chain `r` with `L + 1` points, whose faces are `fs`: `φ ∘ ∂ = 0`
for the free cells and the second cells of the pairs of the level below, and `φ_a ∘ ∂ = v φ_b` for
the pairs `∂ b = v a` (the cells `b` are `bs`, from the level above). -/
def cochainAt (lv : FLevel) (bs : List FCell) (fs : List (ℕ × ℤ)) (r : ℕ) : Bool :=
  lall (cocycleAt fs) lv.frees && lall (cocycleAt fs) lv.bcells &&
    lall (fun x ↦ isz (Int.sub (sfold x.1.2.φ fs) (Int.mul x.1.1 (x.2.φ r)))) (lzip lv.pairs bs)

/-- Whether some face of a chain lies in a support. -/
def hits (u : ℕ) (fs : List (ℕ × ℤ)) : Bool := fs.rec false fun q _ ih ↦ tb u q.1 || ih

/-- The cochain relations of the cells at level `L`, checked at the chains with `L + 1` points
some face of which lies in the support of a cochain, or in the support of a cochain `b`. -/
def fCochainOK (lv lvN : FLevel) (L : ℕ) : Bool :=
  allBelow lvN.nl fun r ↦
    bif hits (suppUnion lv.cells) (bdIdx lvN (L + 1) r) || tb (suppUnion lvN.bcells) r then
      cochainAt lv lvN.bcells (bdIdx lvN (L + 1) r) r
    else true

/-- `∂ z = v w` for a cycle `z` of chains with `L` points (data `lv`). -/
def chainEq (W : ℕ) (lv : FLevel) (L : ℕ) (z : List (ℕ × ℤ)) (v : ℤ) (w : List (ℕ × ℤ)) :
    Bool :=
  evZero W (lapp (lbind (fun p ↦ lmap (fun q ↦ (q.1, p.2 * q.2)) (bdIdx lv L p.1)) z)
    (scale (-v) w))

/-- The cycle of a cell has indices of chains with `L` points (data `lv`). -/
def zIdxOK (lv : FLevel) (C : FCell) : Bool := lall (fun p ↦ Nat.blt p.1 lv.nl) C.z

/-- `φ(z) = 1`. -/
def unitPairing (C : FCell) : Bool := isz (Int.sub (sfold C.φ C.z) 1)

/-- The relations of the cycles of the cells at level `L`: indices, `∂ z = 0` and `φ(z) = 1` for
the free cells and the first cells `a` of the pairs, `v ≠ 0`, and, for the pairs `∂ b = v a`, the
second cells `b` (data `lvN` of the level above) with `∂ z_b = v z_a`. -/
def cellsOK (W : ℕ) (lv lvN : FLevel) (L : ℕ) : Bool :=
  lall (zIdxOK lv) lv.cells &&
    lall (fun C ↦ chainEq W lv L C.z 0 [] && unitPairing C) lv.frees &&
    lall (fun p ↦ !isz p.1 && chainEq W lv L p.2.z 0 [] && unitPairing p.2) lv.pairs &&
    Nat.beq (llen lv.pairs) (llen lvN.bcells) &&
    lall (fun x ↦ chainEq W lvN (L + 1) x.2.z x.1.1 x.1.2.z) (lzip lv.pairs lvN.bcells)

/-! ### All the checks -/

/-- The rows of the identity at the chains `s, …, s + n - 1` with `L` points. -/
def FCert.rowsOK (F : FCert) (L s n : ℕ) : Bool :=
  n.rec true fun k ih ↦
    fRowOK F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L (Nat.add s k) && ih

/-- The checks of the cells at level `L` and of the bound for the identity there. -/
def FCert.levelOK (F : FCert) (L : ℕ) : Bool :=
  boundOK F.W (F.lvl (L - 1)) (F.lvl L) L && fCochainOK (F.lvl L) (F.lvl (L + 1)) L &&
    cellsOK F.W (F.lvl L) (F.lvl (L + 1)) L

/-- The checks that involve the tuples of `c` (computed once): they are valid and have fewer than
`T` labels, `T` being the number of levels; the tables of masks and faces of each level describe
them; and level `0` has no cells `b`. -/
def FCert.globalOK (c : Code) (F : FCert) : Bool :=
  topOK c (llen F.levels) && lall (validT c) (allTuples c) &&
    Nat.beq (llen (F.lvl 0).bcells) 0 &&
    allBelow (llen F.levels) fun L ↦ tuplesOK c (F.lvl (L - 1)) (F.lvl L) L

/-- **All the checks of a fast certificate.** -/
def FCert.ok (c : Code) (F : FCert) : Bool :=
  F.globalOK c && allBelow (llen F.levels) fun L ↦ F.levelOK L && F.rowsOK L 0 (F.lvl L).nl

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertTuples
section _Consolidated_004

/-!
# Specifications of the tuple computations

The specifications of the computations of
`TopologyByExample.Wip.FiniteT0FullHomologyCertBasic` that do not involve chain modules.

* `testBit_tmask`: the mask of a tuple has the bits of its labels.
* `Good`: a tuple whose labels decrease along the order of the code; `good_of_validT`: valid
  tuples are good, with labels below `c.n`.
* `mem_allTuples`: every good tuple with labels below `c.n` is listed by `allTuples`.
* `sum_faces`: the faces of a strictly decreasing tuple, summed against any function of masks,
  are the alternating sum over its labels of the masks with one label removed.
* `sum_eq_zero_of_isZero`: a formal sum that `isZero` accepts vanishes in every additive group.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

/-! ### Masks of tuples -/

theorem tmask_nil : tmask [] = 0 := rfl

theorem tmask_cons (a : ℕ) (l : List ℕ) : tmask (a :: l) = 2 ^ a ||| tmask l := rfl

@[simp] theorem testBit_tmask (l : List ℕ) (j : ℕ) : (tmask l).testBit j = decide (j ∈ l) := by
  induction l with
  | nil => simp only [tmask_nil, Nat.zero_testBit, List.not_mem_nil, decide_false]
  | cons a l ih =>
    rw [tmask_cons, Nat.testBit_or, ih, Nat.testBit_two_pow]
    by_cases h : j = a
    · subst h
      simp only [decide_true, Bool.true_or, List.mem_cons, true_or]
    · simp only [Ne.symm h, decide_false, Bool.false_or, List.mem_cons, h, false_or]

theorem tmask_eq_of_mem_iff {l l' : List ℕ} (h : ∀ j, j ∈ l ↔ j ∈ l') : tmask l = tmask l' :=
  Nat.eq_of_testBit_eq fun j ↦ by simp only [testBit_tmask, h]

theorem faces_nil : faces [] = [] := rfl

theorem faces_cons (a : ℕ) (l : List ℕ) :
    faces (a :: l) = (tmask l, sgn l.length) :: (faces l).map fun p ↦ (p.1 ||| 2 ^ a, p.2) := by
  simp only [faces, llen_eq, lmap_eq]

/-! ### Good tuples -/

/-- A tuple is good for `c` when each label is larger than every later one and lies above it in
the order of `c`. -/
def Good (c : Code) (l : List ℕ) : Prop :=
  l.Pairwise fun a b ↦ b < a ∧ (c.row a).testBit b = true

theorem testBit_row_trans {c : Code} {a b b' : ℕ} (ha : a < c.n) (hab : (c.row a).testBit b)
    (hbb' : (c.row b).testBit b') : (c.row a).testBit b' := by
  have hb := c.lt_of_testBit_row hab
  have hb' := c.lt_of_testBit_row hbb'
  have h₁ : (⟨b, hb⟩ : c.Space) ≤ ⟨a, ha⟩ := Code.le_iff_testBit.mpr hab
  have h₂ : (⟨b', hb'⟩ : c.Space) ≤ ⟨b, hb⟩ := Code.le_iff_testBit.mpr hbb'
  exact Code.le_iff_testBit.mp (h₂.trans h₁)

theorem validFrom_cons (c : Code) (a : ℕ) (l : List ℕ) (ok : ℕ → Bool) :
    validFrom c (a :: l) ok = (ok a && validFrom c l fun b ↦ Nat.blt b a && bit (c.row a) b) :=
  rfl

theorem good_of_validFrom (c : Code) (l : List ℕ) (ok : ℕ → Bool)
    (hn : ∀ b, ok b = true → b < c.n)
    (hcl : ∀ b b', ok b = true → b' < b → (c.row b).testBit b' = true → ok b' = true)
    (h : validFrom c l ok = true) : Good c l ∧ ∀ x ∈ l, ok x = true := by
  induction l generalizing ok with
  | nil => exact ⟨List.Pairwise.nil, by simp⟩
  | cons a t ih =>
    rw [validFrom_cons, Bool.and_eq_true] at h
    have ha := hn a h.1
    obtain ⟨hgood, hall⟩ := ih _ (fun b hb ↦ by
        simp only [Bool.and_eq_true, Nat.blt_eq] at hb
        omega)
      (fun b b' hb hb' hbb' ↦ by
        simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at hb ⊢
        exact ⟨by omega, testBit_row_trans ha hb.2 hbb'⟩) h.2
    refine ⟨List.Pairwise.cons (fun x hx ↦ ?_) hgood, ?_⟩
    · have := hall x hx
      simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at this
      exact this
    · intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact h.1
      · have := hall x hx
        simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at this
        exact hcl a x h.1 this.1 this.2

/-- Valid tuples are good, with labels below `c.n`. -/
theorem good_of_validT {c : Code} {l : List ℕ} (h : validT c l = true) :
    Good c l ∧ ∀ x ∈ l, x < c.n := by
  have := good_of_validFrom c l (fun a ↦ Nat.blt a c.n) (fun b hb ↦ by simpa using hb)
    (fun b b' hb hb' _ ↦ by simp only [Nat.blt_eq] at hb ⊢; omega) h
  exact ⟨this.1, fun x hx ↦ by simpa only [Nat.blt_eq] using this.2 x hx⟩

theorem Good.nodup {c : Code} {l : List ℕ} (h : Good c l) : l.Nodup :=
  h.imp fun h ↦ h.1.ne'

theorem Good.erase {c : Code} {l : List ℕ} (h : Good c l) (x : ℕ) : Good c (l.erase x) :=
  h.sublist (List.erase_sublist ..)

/-! ### Completeness of `allTuples` -/

theorem mem_tuplesAux (c : Code) (rs : List ℕ) (i : ℕ) (acc : List (List ℕ))
    (hrs : rs = c.rows.drop i)
    (hacc : ∀ l, Good c l → (∀ x ∈ l, x < i) → l ∈ acc) (l : List ℕ) (hl : Good c l)
    (hlt : ∀ x ∈ l, x < i + rs.length) : l ∈ tuplesAux rs i acc := by
  induction rs generalizing i acc with
  | nil => exact hacc l hl (by simpa only [List.length_nil, add_zero] using hlt)
  | cons r rs ih =>
    have hi : i < c.rows.length := by
      by_contra h
      rw [List.drop_eq_nil_of_le (by omega)] at hrs
      exact List.cons_ne_nil _ _ hrs
    rw [List.drop_eq_getElem_cons hi] at hrs
    obtain ⟨hr, hrs'⟩ := List.cons_eq_cons.mp hrs
    rw [← List.getD_eq_getElem _ 0 hi, ← Code.row] at hr
    refine ih (i + 1) _ hrs' (fun l hl hlt ↦ ?_) (fun x hx ↦ by
      have := hlt x hx
      simp only [List.length_cons] at this
      omega)
    simp only [extendAll, lapp_eq, lmap_eq, lfilter_eq, List.mem_append, List.mem_map,
      List.mem_filter]
    cases l with
    | nil => exact Or.inl (hacc [] hl (by simp))
    | cons a t =>
      have ht : Good c t := (List.pairwise_cons.mp hl).2
      have hta : ∀ x ∈ t, x < a := fun x hx ↦ ((List.pairwise_cons.mp hl).1 x hx).1
      by_cases hai : a < i
      · refine Or.inl (hacc _ hl fun x hx ↦ ?_)
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hai
        · exact (hta x hx).trans hai
      · have hai : a = i := by have := hlt a (by simp only [List.mem_cons, true_or]); omega
        subst hai
        refine Or.inr ⟨t, ⟨hacc t ht fun x hx ↦ hta x hx, ?_⟩, rfl⟩
        cases t with
        | nil => rfl
        | cons b t' =>
          simp only [extendable, bit_eq_testBit, hr]
          exact ((List.pairwise_cons.mp hl).1 b (by simp only [List.mem_cons, true_or])).2

private theorem collectChains_append (bs : List ChainBlock) (xs : List (List ℕ)) :
    collectChains (fun _ ↦ true) bs xs = collectChains (fun _ ↦ true) bs [] ++ xs := by
  induction bs generalizing xs with
  | nil => rfl
  | cons b bs ih =>
    let ts := lmap (b.1 :: ·) b.2
    change collectChains (fun _ ↦ true) bs (lapp ts xs) =
      collectChains (fun _ ↦ true) bs (lapp ts []) ++ xs
    rw [ih, ih (lapp ts []), lapp_eq, lapp_eq, List.append_nil, List.append_assoc]

private theorem filter_collectChains (row : ℕ) (bs : List ChainBlock) (xs : List (List ℕ)) :
    (collectChains (fun _ ↦ true) bs xs).filter (extendable row) =
      collectChains (bit row) bs (xs.filter (extendable row)) := by
  induction bs generalizing xs with
  | nil => rfl
  | cons b bs ih =>
    change (collectChains (fun _ ↦ true) bs (lapp (lmap (b.1 :: ·) b.2) xs)).filter
        (extendable row) =
      collectChains (bit row) bs (bif bit row b.1 then lapp (lmap (b.1 :: ·) b.2)
        (xs.filter (extendable row)) else xs.filter (extendable row))
    rw [ih, lapp_eq, List.filter_append]
    cases h : bit row b.1 <;> rw [bit_eq_testBit] at h <;>
      simp [List.filter_map, Function.comp_def, extendable, h]

theorem chainBlocks_eq (rows : List ℕ) (i : ℕ) (bs : List ChainBlock) :
    chainBlocks rows i bs = tuplesAux rows i ([] :: collectChains (fun _ ↦ true) bs []) := by
  induction rows generalizing i bs with
  | nil => rfl
  | cons r rs ih =>
    change chainBlocks rs (i + 1) ((i, [] :: collectChains (bit r) bs []) :: bs) =
      tuplesAux rs (i + 1) (extendAll i r ([] :: collectChains (fun _ ↦ true) bs []))
    rw [ih]
    congr 1
    change [] :: collectChains (fun _ ↦ true) bs
      (lapp (lmap (i :: ·) ([] :: collectChains (bit r) bs [])) []) = _
    rw [collectChains_append]
    simp only [extendAll, lapp_eq, lmap_eq, lfilter_eq, List.filter_cons, filter_collectChains,
      List.append_nil]
    rfl

/-- Every good tuple with labels below `c.n` is listed by `allTuples`. -/
theorem mem_allTuples {c : Code} {l : List ℕ} (hl : Good c l) (hlt : ∀ x ∈ l, x < c.n) :
    l ∈ allTuples c := by
  rw [allTuples, chainBlocks_eq]
  refine mem_tuplesAux c c.rows 0 [[]] (by simp) (fun l _ h ↦ ?_) l hl (by simpa [Code.n] using hlt)
  cases l with
  | nil => simp only [List.mem_cons, List.not_mem_nil, or_false]
  | cons a t => exact absurd (h a (by simp only [List.mem_cons, true_or])) (Nat.not_lt_zero _)

theorem mem_levelTuples {c : Code} {l : List ℕ} {L : ℕ} :
    l ∈ levelTuples c L ↔ l ∈ allTuples c ∧ l.length = L := by
  simp only [levelTuples, llen_eq, lfilter_eq, List.mem_filter, Nat.beq_eq]

/-! ### Faces -/

theorem sgn_cast {M : Type*} [AddCommGroup M] (n : ℕ) (v : M) :
    sgn n • v = ((-1 : ℤ) ^ n) • v := by rw [sgn_eq]

/-- The faces of a strictly decreasing tuple: the alternating sum, over its labels `x`, of the
tuple with `x` removed, with the sign `(-1) ^ #{y < x}`. -/
theorem sum_faces {M : Type*} [AddCommGroup M] (G : ℕ → M) (l : List ℕ)
    (hl : l.Pairwise (· > ·)) :
    ((faces l).map fun p ↦ p.2 • G p.1).sum =
      ∑ x ∈ l.toFinset, ((-1 : ℤ) ^ (l.filter (· < x)).length) • G (tmask (l.erase x)) := by
  induction l generalizing G with
  | nil => simp only [faces_nil, List.map_nil, List.sum_nil, List.toFinset_nil, Int.reduceNeg,
      List.filter_nil, List.length_nil, pow_zero, List.erase_nil, one_smul, Finset.sum_const,
      Finset.card_empty, zero_nsmul]
  | cons a t ih =>
    obtain ⟨hat, ht⟩ := List.pairwise_cons.mp hl
    have hnot : a ∉ t := fun h ↦ lt_irrefl a (hat a h)
    rw [faces_cons, List.map_cons, List.sum_cons, List.map_map, sgn_eq]
    have := ih (fun m ↦ G (m ||| 2 ^ a)) ht
    simp only [Function.comp_def] at this ⊢
    rw [this, List.toFinset_cons, Finset.sum_insert (by simpa only [List.mem_toFinset] using hnot)]
    congr 1
    · have hf : (a :: t).filter (· < a) = t := by
        rw [List.filter_cons_of_neg (by simp), List.filter_eq_self.mpr]
        intro x hx
        simpa only [decide_eq_true_eq, gt_iff_lt] using hat x hx
      rw [hf, List.erase_cons_head]
    · refine Finset.sum_congr rfl fun x hx ↦ ?_
      have hx : x ∈ t := by simpa only [List.mem_toFinset] using hx
      have hxa : x < a := hat x hx
      rw [List.filter_cons_of_neg (by simp only [decide_eq_true_eq, not_lt]; omega),
        List.erase_cons_tail (by simp only [beq_iff_eq]; omega), tmask_cons, Nat.lor_comm]

/-- Each face of a tuple is its mask with one label removed. -/
theorem exists_of_mem_faces {l : List ℕ} (hl : l.Nodup) {q : ℕ × ℤ} (hq : q ∈ faces l) :
    ∃ x ∈ l, q.1 = tmask (l.erase x) := by
  induction l generalizing q with
  | nil => simp only [faces_nil, List.not_mem_nil] at hq
  | cons a t ih =>
    obtain ⟨hnot, ht⟩ := List.nodup_cons.mp hl
    rw [faces_cons] at hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨a, by simp only [List.mem_cons, true_or], by simp only [List.erase_cons_head]⟩
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hq
      obtain ⟨x, hx, hpx⟩ := ih ht hp
      have hxa : x ≠ a := fun h ↦ hnot (h ▸ hx)
      refine ⟨x, by simp only [List.mem_cons, hx, or_true], ?_⟩
      rw [List.erase_cons_tail (by simpa using hxa.symm), tmask_cons, hpx, Nat.lor_comm]

/-! ### Formal sums that vanish -/

section Trees

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

/-- The value of a tree of coefficients. -/
def treeVal (t : Tree ℤ) : M := t.sum fun k v ↦ v • G k

theorem treeVal_insertWith (m : ℕ) (a : ℤ) (t : Tree ℤ) :
    treeVal G (t.insertWith (· + ·) m (scr m) a) = treeVal G t + a • G m := by
  induction t with
  | leaf => simp only [treeVal, Tree.insertWith, Tree.sum, zero_add, add_zero]
  | node l k sk v r ihl ihr =>
    simp only [treeVal] at ihl ihr ⊢
    by_cases hmk : m = k
    · subst hmk
      simp only [Tree.insertWith, Nat.beq_refl, Bool.cond_true, Tree.sum, add_smul]
      abel
    · have hb : Nat.beq m k = false := Bool.eq_false_iff.mpr fun h ↦ hmk (Nat.eq_of_beq_eq_true h)
      cases hs : Nat.blt (scr m) sk
      · simp only [Tree.insertWith, hb, hs, Bool.cond_false, Tree.sum] at ihr ⊢
        rw [ihr]
        abel
      · simp only [Tree.insertWith, hb, hs, Bool.cond_false, Bool.cond_true, Tree.sum] at ihl ⊢
        rw [ihl]
        abel

theorem treeVal_addInto (s : List (ℕ × ℤ)) (t : Tree ℤ) :
    treeVal G (addInto s t) = treeVal G t + (s.map fun p ↦ p.2 • G p.1).sum := by
  induction s generalizing t with
  | nil => simp only [addInto, List.map_nil, List.sum_nil, add_zero]
  | cons p s ih =>
    change treeVal G (addInto s (t.insertWith (· + ·) p.1 (scr p.1) p.2)) = _
    rw [ih, treeVal_insertWith, List.map_cons, List.sum_cons, add_assoc]

theorem treeVal_eq_zero_of_all (t : Tree ℤ) (h : t.all isz = true) : treeVal G t = 0 := by
  induction t with
  | leaf => rfl
  | node l k sk v r ihl ihr =>
    simp only [Tree.all, Bool.and_eq_true, isz_iff] at h
    simp only [treeVal] at ihl ihr ⊢
    rw [Tree.sum, ihl h.1.1, ihr h.2, h.1.2]
    simp only [zero_smul, add_zero]

/-- A formal sum accepted by `isZero` vanishes, wherever its masks are sent. -/
theorem sum_eq_zero_of_isZero {s : List (ℕ × ℤ)} (h : isZero s = true) :
    (s.map fun p ↦ p.2 • G p.1).sum = 0 := by
  have := treeVal_addInto G s .leaf
  rw [treeVal_eq_zero_of_all G _ h] at this
  simpa only [treeVal, Tree.sum, zero_add] using this.symm

end Trees

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyRChains
section _Consolidated_005

/-!
# The chain complex of the order complex with coefficients in a commutative ring

This file redoes the rational constructions of `TopologyByExample.Slices.FiniteT0.Lefschetz` and
`TopologyByExample.Slices.FiniteT0.HomologyChains` with coefficients in an arbitrary commutative
ring `R`. For a partial order `α`, `ChainSpace R α k` is the free `R`-module on the chains of `α`
with `k` points, and `boundary R α k` is the usual alternating face map, the sign of the face
opposite `x` being `(-1) ^ #{y ∈ s | y < x}`. Together they form the augmented chain complex of the
order complex of `α` (degree `0` is spanned by the empty chain). The proof of `∂ ∘ ∂ = 0`
(`boundary_comp_boundary`) pairs the term for removing `x` then `y` with the term for removing `y`
then `x`, so it needs no division by `2`.

The non-augmented complex `orderChainComplex R P` has the chains of `n + 1` points in degree `n`.
For a partial order with the upper-set topology, sending a chain to its singular simplex
(`TopologyByExample.OrderHomology.simplex`) is a chain map `comparison R P` to the singular chains
with coefficients in `R`, natural for order embeddings. Its being a quasi-isomorphism is proved in
`TopologyByExample.Wip.FiniteT0FullHomologyRGluing`.

For `R = ℚ` every definition here is the rational one: `orderChainComplex_rat` and
`comparison_rat` hold by `rfl`.

## Main definitions

* `OrderHomologyR.ChainSpace`, `OrderHomologyR.boundary`: the augmented chain complex.
* `OrderHomologyR.OrderComplexAcyclic`: exactness of the augmented complex (vanishing reduced
  homology of the order complex with coefficients in `R`).
* `OrderHomologyR.orderChainComplex`, `OrderHomologyR.orderChainMap`: the non-augmented complex
  and the chain maps of order embeddings.
* `OrderHomologyR.comparison`: the comparison chain map to singular chains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain rankIn)

variable (R : Type) [CommRing R]

/-- The degree-`k` term of the augmented chain complex of the order complex with coefficients in
`R`: the free `R`-module on the chains with `k` points. -/
abbrev ChainSpace (α : Type u) [PartialOrder α] (k : ℕ) : Type u := Chain α k →₀ R

variable {α : Type u} [PartialOrder α]

open Classical in
/-- The basis vector of a finite set, `0` unless it is a chain with `k` points. -/
def vec (k : ℕ) (t : Finset α) : ChainSpace R α k :=
  if h : IsChain (· ≤ ·) (t : Set α) ∧ t.card = k then Finsupp.single ⟨t, h.1, h.2⟩ 1 else 0

open Classical in
/-- The sign `(-1) ^ #{y ∈ s | y < x}` of the face of `s` opposite `x`. -/
def sign (s : Finset α) (x : α) : R := (-1) ^ (s.filter (· < x)).card

variable (α) in
open Classical in
/-- The boundary map of the augmented chain complex of the order complex:
`∂ s = ∑ x ∈ s, (-1) ^ #{y ∈ s | y < x} • (s \ {x})`. -/
def boundary (k : ℕ) : ChainSpace R α (k + 1) →ₗ[R] ChainSpace R α k :=
  Finsupp.linearCombination R fun s ↦
    ∑ x ∈ s.carrier, sign R s.carrier x • vec R k (s.carrier.erase x)

/-! ### Basic lemmas -/

theorem sign_eq_rankIn (s : Finset α) (x : α) : sign R s x = (-1) ^ rankIn s x := rfl

theorem vec_eq_single {k : ℕ} (s : Chain α k) : vec R k s.carrier = Finsupp.single s 1 := by
  unfold vec
  rw [dite_eq_left ⟨s.isChain, s.card_eq⟩]

open Classical in
theorem boundary_single {k : ℕ} (s : Chain α (k + 1)) :
    boundary R α k (Finsupp.single s 1) =
      ∑ x ∈ s.carrier, sign R s.carrier x • vec R k (s.carrier.erase x) := by
  simp only [boundary, Finsupp.linearCombination_single, one_smul]

open Classical in
theorem boundary_vec {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k + 1) :
    boundary R α k (vec R (k + 1) t) = ∑ x ∈ t, sign R t x • vec R k (t.erase x) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α (k + 1)).carrier from rfl, vec_eq_single, boundary_single]

open Classical in
/-- Removing a point `x` of a chain changes the sign of the face opposite `y ≠ x` exactly when
`x < y`. -/
theorem sign_erase {s : Finset α} {x y : α} (hx : x ∈ s) :
    sign R (s.erase x) y = if x < y then -sign R s y else sign R s y := by
  unfold sign
  have : (s.erase x).filter (· < y) = (s.filter (· < y)).erase x := by
    ext z
    simp only [Finset.mem_filter, Finset.mem_erase]
    tauto
  rw [this]
  split_ifs with h
  · have hmem : x ∈ s.filter (· < y) := Finset.mem_filter.mpr ⟨hx, h⟩
    rw [Finset.card_erase_of_mem hmem]
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_lt (Finset.card_pos.mpr ⟨x, hmem⟩)
    rw [hm]
    simp only [zero_add, add_tsub_cancel_right, pow_succ, mul_neg, mul_one, neg_neg]
  · rw [Finset.erase_eq_of_notMem (s := s.filter (· < y)) (a := x)
      (fun h' ↦ h (Finset.mem_filter.mp h').2)]

/-! ### `∂ ∘ ∂ = 0` -/

theorem boundary_boundary_single {k : ℕ} (s : Chain α (k + 2)) :
    boundary R α k (boundary R α (k + 1) (Finsupp.single s 1)) = 0 := by
  classical
  rw [boundary_single, map_sum]
  have hterm (x : α) (hx : x ∈ s.carrier) :
      boundary R α k (sign R s.carrier x • vec R (k + 1) (s.carrier.erase x)) =
      ∑ y ∈ s.carrier, if y = x then 0 else
        (sign R s.carrier x * sign R (s.carrier.erase x) y) •
          vec R k ((s.carrier.erase x).erase y) := by
    rw [map_smul, boundary_vec R (s.isChain.mono (by simp))
      (by rw [Finset.card_erase_of_mem hx, s.card_eq]; rfl),
      Finset.smul_sum, ← Finset.sum_erase_add _ _ hx, ite_eq_left rfl, add_zero]
    refine Finset.sum_congr rfl fun y hy ↦ ?_
    rw [ite_eq_right (Finset.ne_of_mem_erase hy), smul_smul]
  rw [Finset.sum_congr rfl hterm]
  set G : α → α → ChainSpace R α k := fun x y ↦ if y = x then 0 else
    (sign R s.carrier x * sign R (s.carrier.erase x) y) • vec R k ((s.carrier.erase x).erase y)
  have hanti (x y : α) (hx : x ∈ s.carrier) (hy : y ∈ s.carrier) : G x y = -G y x := by
    simp only [G]
    by_cases hxy : y = x
    · subst hxy
      simp only [↓reduceIte, neg_zero]
    rw [ite_eq_right hxy, ite_eq_right (Ne.symm hxy), sign_erase R hx, sign_erase R hy,
      Finset.erase_right_comm]
    rcases s.isChain.total hx hy with h | h
    · have hlt : x < y := lt_of_le_of_ne h (Ne.symm hxy)
      rw [ite_eq_left hlt, ite_eq_right (not_lt_of_gt hlt), ← neg_smul]
      congr 1
      ring
    · have hlt : y < x := lt_of_le_of_ne h hxy
      rw [ite_eq_right (not_lt_of_gt hlt), ite_eq_left hlt, ← neg_smul]
      congr 1
      ring
  rw [← Finset.sum_product' (f := G)]
  refine Finset.sum_involution (fun p _ ↦ p.swap) (fun p hp ↦ ?_) (fun p _ hne heq ↦ ?_)
    (fun p hp ↦ ?_) (fun p _ ↦ p.swap_swap)
  · rw [Finset.mem_product] at hp
    rw [Prod.fst_swap, Prod.snd_swap, hanti p.1 p.2 hp.1 hp.2, neg_add_cancel]
  · refine hne ?_
    have h : p.2 = p.1 := congrArg Prod.fst heq
    simp only [G, ite_eq_left h]
  · rw [Finset.mem_product] at hp ⊢
    exact ⟨hp.2, hp.1⟩

/-- The boundary of a boundary is zero. -/
theorem boundary_comp_boundary (k : ℕ) : boundary R α k ∘ₗ boundary R α (k + 1) = 0 := by
  ext s
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply]
  rw [boundary_boundary_single]

theorem boundary_boundary (k : ℕ) (x : ChainSpace R α (k + 2)) :
    boundary R α k (boundary R α (k + 1) x) = 0 :=
  congr($(boundary_comp_boundary R k) x)

/-! ### Acyclicity of the augmented complex -/

variable (α) in
/-- The order complex of `α` is *acyclic over `R`* if its augmented chain complex with
coefficients in `R` is exact: the augmentation is surjective and every cycle is a boundary. For a
nontrivial ring this says that the order complex is nonempty with vanishing reduced homology. -/
structure OrderComplexAcyclic : Prop where
  /-- The augmentation is surjective. -/
  surjective_boundary_zero : Function.Surjective (boundary R α 0)
  /-- Every cycle is a boundary. -/
  ker_le_range : ∀ k, LinearMap.ker (boundary R α k) ≤ LinearMap.range (boundary R α (k + 1))

/-- A contracting homotopy of the augmented chain complex certifies acyclicity. -/
theorem OrderComplexAcyclic.of_homotopy (h : ∀ k, ChainSpace R α k →ₗ[R] ChainSpace R α (k + 1))
    (h₀ : boundary R α 0 ∘ₗ h 0 = LinearMap.id)
    (hsucc : ∀ k, boundary R α (k + 1) ∘ₗ h (k + 1) + h k ∘ₗ boundary R α k = LinearMap.id) :
    OrderComplexAcyclic R α where
  surjective_boundary_zero y := ⟨h 0 y, congr($h₀ y)⟩
  ker_le_range k x hx := by
    refine ⟨h (k + 1) x, ?_⟩
    have := congr($(hsucc k) x)
    rw [LinearMap.mem_ker] at hx
    simpa only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply, hx, map_zero,
        add_zero, LinearMap.id_coe, id_eq] using this

/-! ### Degree zero -/

variable (ι : Type*) in
/-- The augmentation of a free module: the sum of the coefficients. -/
def augmentation : (ι →₀ R) →ₗ[R] R := Finsupp.linearCombination R fun _ ↦ 1

theorem augmentation_single {ι : Type*} (i : ι) (r : R) :
    augmentation R ι (Finsupp.single i r) = r := by
  simp only [augmentation, Finsupp.linearCombination_single, smul_eq_mul, mul_one]

theorem boundary_zero_single (s : Chain α 1) :
    boundary R α 0 (Finsupp.single s 1) = Finsupp.single default 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_one, sign_eq_rankIn, Chain.rank_vertex,
    Fin.val_zero, pow_zero, one_smul,
    show s.carrier.erase (s.vertex 0) = (s.face 0).carrier from rfl, vec_eq_single,
    Subsingleton.elim (s.face 0) default]

theorem boundary_zero_apply (x : ChainSpace R α 1) :
    boundary R α 0 x = augmentation R _ x • Finsupp.single default 1 := by
  have : boundary R α 0 =
      LinearMap.toSpanSingleton R (ChainSpace R α 0) (Finsupp.single default 1) ∘ₗ
        augmentation R (Chain α 1) := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        boundary_zero_single, augmentation_single, LinearMap.toSpanSingleton_apply, one_smul]
  exact congr($this x)

/-- A `0`-chain lies in the kernel of the augmentation map exactly when its coefficients sum to
zero. -/
theorem boundary_zero_eq_zero_iff (x : ChainSpace R α 1) :
    boundary R α 0 x = 0 ↔ augmentation R _ x = 0 := by
  rw [boundary_zero_apply]
  constructor
  · intro h
    simpa only [Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.single_eq_same,
        Finsupp.coe_zero, Pi.zero_apply] using congr($h default)
  · intro h
    rw [h, zero_smul]

/-! ### Order embeddings -/

variable {β : Type u} [PartialOrder β]

theorem sign_map (f : α ↪o β) (s : Finset α) (x : α) :
    sign R (s.map f.toEmbedding) (f x) = sign R s x := by
  classical
  rw [sign_eq_rankIn, sign_eq_rankIn]
  congr 1
  unfold rankIn
  rw [Finset.filter_map, Finset.card_map]
  congr 1
  ext y
  simp only [RelEmbedding.coe_toEmbedding, Function.comp_apply, f.lt_iff_lt, Finset.mem_filter]

/-- The map of chain modules induced by an order embedding. -/
def mapChainSpace (f : α ↪o β) (k : ℕ) : ChainSpace R α k →ₗ[R] ChainSpace R β k :=
  Finsupp.lmapDomain R R (Chain.map f)

theorem mapChainSpace_single (f : α ↪o β) {k : ℕ} (s : Chain α k) (r : R) :
    mapChainSpace R f k (Finsupp.single s r) = Finsupp.single (s.map f) r :=
  Finsupp.mapDomain_single

theorem mapChainSpace_vec (f : α ↪o β) {k : ℕ} {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) (hk : t.card = k) :
    mapChainSpace R f k (vec R k t) = vec R k (t.map f.toEmbedding) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α k).carrier from rfl, vec_eq_single, mapChainSpace_single]
  exact (vec_eq_single R _).symm

theorem boundary_comp_mapChainSpace (f : α ↪o β) (k : ℕ) :
    boundary R β k ∘ₗ mapChainSpace R f (k + 1) = mapChainSpace R f k ∘ₗ boundary R α k := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single, boundary_single,
    map_sum, map_smul]
  change ∑ y ∈ s.carrier.map f.toEmbedding, _ = _
  rw [Finset.sum_map]
  refine Finset.sum_congr rfl fun x hx ↦ ?_
  change sign R (s.carrier.map f.toEmbedding) (f x) •
    vec R k ((s.carrier.map f.toEmbedding).erase (f x)) = _
  rw [sign_map, show f x = f.toEmbedding x from rfl, ← Finset.map_erase,
    mapChainSpace_vec R f (s.isChain.mono (by simp))
    (by rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel])]

theorem boundary_mapChainSpace (f : α ↪o β) (k : ℕ) (x : ChainSpace R α (k + 1)) :
    boundary R β k (mapChainSpace R f (k + 1) x) = mapChainSpace R f k (boundary R α k x) :=
  congr($(boundary_comp_mapChainSpace R f k) x)

theorem mapChainSpace_comp {γ : Type u} [PartialOrder γ] (f : α ↪o β) (g : β ↪o γ) (k : ℕ) :
    mapChainSpace R g k ∘ₗ mapChainSpace R f k = mapChainSpace R (f.trans g) k := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
      Chain.map_map]

theorem mapChainSpace_refl (k : ℕ) :
    mapChainSpace R (RelEmbedding.refl (α := α) (· ≤ ·)) k = LinearMap.id := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
      Chain.map_refl, LinearMap.id_comp]

theorem mapChainSpace_injective (f : α ↪o β) (k : ℕ) :
    Function.Injective (mapChainSpace R f k) :=
  Finsupp.mapDomain_injective (Chain.map_injective f)

theorem augmentation_mapChainSpace (f : α ↪o β) {k : ℕ} (x : ChainSpace R α k) :
    augmentation R _ (mapChainSpace R f k x) = augmentation R _ x := by
  have : augmentation R (Chain β k) ∘ₗ mapChainSpace R f k = augmentation R _ := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        mapChainSpace_single, augmentation_single]
  exact congr($this x)

/-- A chain-module vector comes from `U` exactly when all the chains in its support lie in `U`. -/
theorem mem_range_mapChainSpace_inclSub {U : Set α} {k : ℕ} {z : ChainSpace R α k} :
    z ∈ LinearMap.range (mapChainSpace R (OrderHomology.inclSub U) k) ↔
      ∀ s ∈ z.support, ∀ x ∈ s.carrier, x ∈ U := by
  classical
  constructor
  · rintro ⟨a, rfl⟩ s hs x hx
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  · intro h
    refine ⟨Finsupp.comapDomain (Chain.map (OrderHomology.inclSub U)) z
      (Chain.map_injective _).injOn, ?_⟩
    refine Finsupp.mapDomain_comapDomain _ (Chain.map_injective _) z fun s hs ↦ ?_
    exact ⟨s.restrict U (h s hs), Chain.map_restrict s U (h s hs)⟩

/-- An order isomorphism transports acyclicity. -/
theorem OrderComplexAcyclic.of_orderIso (e : α ≃o β) (h : OrderComplexAcyclic R α) :
    OrderComplexAcyclic R β := by
  have hsurj (k : ℕ) : Function.Surjective (mapChainSpace R e.toOrderEmbedding k) := by
    intro y
    refine ⟨mapChainSpace R e.symm.toOrderEmbedding k y, ?_⟩
    rw [← LinearMap.comp_apply, mapChainSpace_comp]
    have : e.symm.toOrderEmbedding.trans e.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
      RelEmbedding.ext fun x ↦ e.apply_symm_apply x
    rw [this, mapChainSpace_refl, LinearMap.id_apply]
  refine ⟨fun y ↦ ?_, fun k y hy ↦ ?_⟩
  · obtain ⟨y, rfl⟩ := hsurj 0 y
    obtain ⟨x, rfl⟩ := h.surjective_boundary_zero y
    exact ⟨_, boundary_mapChainSpace R _ 0 x⟩
  · obtain ⟨y, rfl⟩ := hsurj (k + 1) y
    rw [LinearMap.mem_ker, boundary_mapChainSpace] at hy
    have hy' : y ∈ LinearMap.ker (boundary R α k) :=
      mapChainSpace_injective R _ k (hy.trans (map_zero _).symm)
    obtain ⟨x, rfl⟩ := h.ker_le_range k hy'
    exact ⟨_, boundary_mapChainSpace R _ (k + 1) x⟩

/-! ### The non-augmented chain complex -/

section Complex

variable (P : Type u) [PartialOrder P] {Q : Type u} [PartialOrder Q]

/-- The chain complex of the order complex of `P` with coefficients in `R`: in degree `n`, the
free module on the chains of `n + 1` points. -/
abbrev orderChainComplex : ChainComplex (ModuleCat.{u} R) ℕ :=
  ChainComplex.of (fun n ↦ ModuleCat.of R (ChainSpace R P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary R P (n + 1)))
    (fun n ↦ ModuleCat.hom_ext (boundary_comp_boundary R (α := P) (n + 1)))

theorem orderChainComplex_d (n : ℕ) :
    (orderChainComplex R P).d (n + 1) n = ModuleCat.ofHom (boundary R P (n + 1)) :=
  ChainComplex.of_d (fun n ↦ ModuleCat.of R (ChainSpace R P (n + 1)))
    (fun n ↦ ModuleCat.ofHom (boundary R P (n + 1))) n

variable {P}

/-- The chain map of order complexes induced by an order embedding. -/
def orderChainMap (f : P ↪o Q) : orderChainComplex R P ⟶ orderChainComplex R Q :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (mapChainSpace R f (n + 1))) fun n ↦ by
    rw [orderChainComplex_d, orderChainComplex_d]
    exact ModuleCat.hom_ext (boundary_comp_mapChainSpace R f (n + 1))

theorem orderChainMap_f (f : P ↪o Q) (n : ℕ) :
    (orderChainMap R f).f n = ModuleCat.ofHom (mapChainSpace R f (n + 1)) := rfl

theorem orderChainMap_comp {S : Type u} [PartialOrder S] (f : P ↪o Q) (g : Q ↪o S) :
    orderChainMap R f ≫ orderChainMap R g = orderChainMap R (f.trans g) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  exact mapChainSpace_comp R f g (n + 1)

theorem orderChainMap_refl : orderChainMap R (RelEmbedding.refl (α := P) (· ≤ ·)) = 𝟙 _ := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext ?_
  exact mapChainSpace_refl R (n + 1)

theorem isIso_orderChainMap_of_orderIso (e : P ≃o Q) :
    IsIso (orderChainMap R e.toOrderEmbedding) := by
  have h1 : e.toOrderEmbedding.trans e.symm.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.symm_apply_apply x
  have h2 : e.symm.toOrderEmbedding.trans e.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.apply_symm_apply x
  exact ⟨⟨orderChainMap R e.symm.toOrderEmbedding,
    by rw [orderChainMap_comp, h1, orderChainMap_refl],
    by rw [orderChainMap_comp, h2, orderChainMap_refl]⟩⟩

end Complex

/-! ### The comparison chain map -/

section Comparison

variable {P Q : Type u} [PartialOrder P] [PartialOrder Q]
variable [TopologicalSpace P] [Topology.IsUpperSet P]

variable (P) in
/-- In degree `n`, the comparison map sends a chain with `n + 1` points to its singular
simplex. -/
def compareChain (n : ℕ) : ChainSpace R P (n + 1) →ₗ[R] ConcreteChain R P n :=
  Finsupp.lmapDomain R R OrderHomology.simplex

theorem compareChain_single {n : ℕ} (s : Chain P (n + 1)) (r : R) :
    compareChain R P n (Finsupp.single s r) = Finsupp.single (OrderHomology.simplex s) r :=
  Finsupp.mapDomain_single

theorem concreteBoundary_comp_compareChain (n : ℕ) :
    concreteBoundary R P n ∘ₗ compareChain R P (n + 1) =
      compareChain R P n ∘ₗ boundary R P (n + 1) := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, compareChain_single,
    concreteBoundary_single, boundary_single, map_sum, map_smul,
    OrderHomology.simplex_comp_stdFaceMap]
  rw [Chain.sum_carrier]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [sign_eq_rankIn, Chain.rank_vertex, show s.carrier.erase (s.vertex i) = (s.face i).carrier
    from rfl, vec_eq_single, compareChain_single]

variable (P) in
/-- The comparison chain map from the chain complex of the order complex to the concrete singular
chain complex with coefficients in `R`: a chain goes to its singular simplex. -/
def comparison : orderChainComplex R P ⟶ concreteSingularChainComplex R P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (compareChain R P n)) fun n ↦ by
    rw [orderChainComplex_d, concreteSingularChainComplex_d_succ]
    exact ModuleCat.hom_ext (concreteBoundary_comp_compareChain R n)

theorem comparison_f (n : ℕ) : (comparison R P).f n = ModuleCat.ofHom (compareChain R P n) :=
  rfl

theorem compareChain_naturality [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) (n : ℕ) :
    compareChain R Q n ∘ₗ mapChainSpace R f (n + 1) =
      concreteMapChain R ⟨f, hf⟩ n ∘ₗ compareChain R P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [compareChain_single, mapChainSpace_single, concreteMapChain_single,
    OrderHomology.comp_simplex f hf]

/-- The comparison chain map is natural for continuous order embeddings. -/
theorem comparison_naturality [TopologicalSpace Q] [Topology.IsUpperSet Q] (f : P ↪o Q)
    (hf : Continuous f) :
    comparison R P ≫ concreteSingularChainMap R ⟨f, hf⟩ = orderChainMap R f ≫ comparison R Q :=
  HomologicalComplex.hom_ext _ _ fun n ↦
    ModuleCat.hom_ext (compareChain_naturality R f hf n).symm

end Comparison

/-! ### The rational case -/

section Rational

variable (P : Type u) [PartialOrder P]

/-- With rational coefficients the chain complex is the rational one of
`TopologyByExample.Slices.FiniteT0.HomologyChains`. -/
theorem orderChainComplex_rat : orderChainComplex ℚ P = OrderHomology.orderChainComplex P := rfl

/-- With rational coefficients, acyclicity is the rational acyclicity of
`TopologyByExample.Slices.FiniteT0.Lefschetz`. -/
theorem orderComplexAcyclic_rat_iff :
    OrderComplexAcyclic ℚ P ↔ FiniteT0.Lefschetz.OrderComplexAcyclic P :=
  ⟨fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩, fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩⟩

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- With rational coefficients the comparison is the rational one. -/
theorem comparison_rat : comparison ℚ P = OrderHomology.comparison P := rfl

end Rational

end TopologyByExample.OrderHomologyR

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertHodge
section _Consolidated_006

/-!
# The meaning of a homology certificate

A certificate `C` for a poset code `c` (`TopologyByExample.Wip.FiniteT0FullHomologyCertBasic`)
describes, over any commutative ring `R`:

* linear maps `hMap C L` from the chains with `L` points to those with `L + 1` points (the
  homotopy);
* for each cell `a` of a block, a chain `cycle L a.z` and a cochain `cochain a.φ L`.

`Cert.Sound` states, on the bases, the identities below. `Cert.ok` checks them
(`Cert.sound_of_ok`); so does the faster `FCert.ok` of
`TopologyByExample.Wip.FiniteT0FullHomologyCertFast`, through `FCert.sound`:

* `σ = ∂ h σ + h ∂ σ + Σ_a φ_a(σ) z_a` for every chain `σ`, the sum over the cells at the level of
  `σ` (`identity_succ`, `identity_zero`);
* for a free cell `a`: `∂ z_a = 0`, `φ_a ∘ ∂ = 0` and `φ_a(z_a) = 1`;
* for a pair `∂ b = v a`: `∂ z_a = 0`, `∂ z_b = v z_a`, `φ_a ∘ ∂ = v φ_b`, `φ_b ∘ ∂ = 0`, `v ≠ 0`
  and `φ_a(z_a) = 1` (`Block.relations`).

So the reduced complex spanned by the cells is a deformation retract of the augmented chain
complex of the order complex, with a diagonal differential. The consequences for homology are in
`TopologyByExample.Wip.FiniteT0FullHomologyCertClass`. The certificates are produced by
`tools/finite_t0_homology_certificates.py` by Gaussian elimination of unit incidences (algebraic
Morse theory, as in Sköldberg's "Morse theory from an algebraic viewpoint", 2006; not checked
against the source) followed by a unimodular diagonalisation; only the identities above are
checked here, so their soundness does not depend on how they were found.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR
open TopologyByExample.FiniteT0.Lefschetz (Chain)

variable {c : Code}

/-! ### Chains of masks -/

theorem val_injective : Function.Injective (Space.val (c := c)) := by
  rintro ⟨a, ha⟩ ⟨b, hb⟩ rfl
  rfl

theorem mem_maskSet_tmask {l : List ℕ} {x : c.Space} : x ∈ c.maskSet (tmask l) ↔ x.val ∈ l := by
  simp only [mem_maskSet, testBit_tmask, decide_eq_true_eq]

theorem pairwise_or {r : ℕ → ℕ → Prop} {l : List ℕ} (hl : l.Pairwise r) {a b : ℕ} (ha : a ∈ l)
    (hb : b ∈ l) (hab : a ≠ b) : r a b ∨ r b a := by
  induction l with
  | nil => simp only [List.not_mem_nil] at ha
  | cons x t ih =>
    obtain ⟨hx, ht⟩ := List.pairwise_cons.mp hl
    rcases List.mem_cons.mp ha with rfl | ha' <;> rcases List.mem_cons.mp hb with rfl | hb'
    · exact absurd rfl hab
    · exact Or.inl (hx b hb')
    · exact Or.inr (hx a ha')
    · exact ih ht ha' hb'

theorem Good.le_or_le {l : List ℕ} (hl : Good c l) {x y : c.Space} (hx : x.val ∈ l)
    (hy : y.val ∈ l) : x ≤ y ∨ y ≤ x := by
  by_cases hxy : x.val = y.val
  · exact Or.inl (val_injective hxy).le
  rcases pairwise_or hl hx hy hxy with h | h
  · exact Or.inr (Code.le_iff_testBit.mpr h.2)
  · exact Or.inl (Code.le_iff_testBit.mpr h.2)

theorem Good.isChain {l : List ℕ} (hl : Good c l) :
    IsChain (· ≤ ·) (c.maskSet (tmask l) : Set c.Space) := fun _ hx _ hy _ ↦
  hl.le_or_le (mem_maskSet_tmask.mp hx) (mem_maskSet_tmask.mp hy)

theorem Good.lt_iff {l : List ℕ} (hl : Good c l) {x y : c.Space} (hx : x.val ∈ l)
    (hy : y.val ∈ l) : y < x ↔ y.val < x.val := by
  constructor
  · intro h
    exact lt_of_le_of_ne (Code.val_le_of_le h.le) fun he ↦ h.ne (val_injective he)
  · intro h
    rcases hl.le_or_le hx hy with h' | h'
    · exact absurd (Code.val_le_of_le h') (by omega)
    · exact lt_of_le_of_ne h' fun he ↦ by rw [he] at h; omega

theorem image_val_maskSet {l : List ℕ} (hlt : ∀ x ∈ l, x < c.n) :
    (c.maskSet (tmask l)).image Space.val = l.toFinset := by
  ext j
  simp only [Finset.mem_image, mem_maskSet_tmask, List.mem_toFinset]
  exact ⟨fun ⟨x, hx, he⟩ ↦ he ▸ hx, fun h ↦ ⟨⟨j, hlt j h⟩, h, rfl⟩⟩

theorem card_maskSet {l : List ℕ} (hl : l.Nodup) (hlt : ∀ x ∈ l, x < c.n) :
    (c.maskSet (tmask l)).card = l.length := by
  rw [← Finset.card_image_of_injective _ val_injective, image_val_maskSet hlt,
    List.toFinset_card_of_nodup hl]

/-- The mask of a finite set of points. -/
noncomputable def cm (s : Finset c.Space) : ℕ := tmask (s.image Space.val).toList

theorem testBit_cm (s : Finset c.Space) (j : ℕ) :
    (cm s).testBit j = decide (∃ x ∈ s, x.val = j) := by
  simp only [cm, testBit_tmask, Finset.mem_toList, Finset.mem_image]

theorem cm_maskSet {m : ℕ} (hm : ∀ j, m.testBit j = true → j < c.n) : cm (c.maskSet m) = m := by
  refine Nat.eq_of_testBit_eq fun j ↦ ?_
  rw [testBit_cm]
  by_cases h : m.testBit j = true
  · simpa only [mem_maskSet, h, decide_eq_true_eq] using ⟨⟨j, hm j h⟩, h, rfl⟩
  · have h' : ¬ ∃ x ∈ c.maskSet m, x.val = j := fun ⟨x, hx, he⟩ ↦ h (he ▸ mem_maskSet.mp hx)
    rw [decide_eq_false h']
    simpa only [Bool.false_eq, Bool.not_eq_true] using h

theorem testBit_tmask_lt {l : List ℕ} (hlt : ∀ x ∈ l, x < c.n) :
    ∀ j, (tmask l).testBit j = true → j < c.n := fun j hj ↦ hlt j (by simpa using hj)

/-- A good tuple with labels below `c.n` as a chain. -/
def Good.chain {l : List ℕ} (hl : Good c l) (hlt : ∀ x ∈ l, x < c.n) : Chain c.Space l.length :=
  ⟨c.maskSet (tmask l), hl.isChain, card_maskSet hl.nodup hlt⟩

/-- Every chain is the chain of a good tuple. -/
theorem exists_tuple {L : ℕ} (σ : Chain c.Space L) :
    ∃ t : List ℕ, Good c t ∧ (∀ x ∈ t, x < c.n) ∧ t.length = L ∧
      c.maskSet (tmask t) = σ.carrier := by
  let t := (σ.carrier.image Space.val).sort (· ≥ ·)
  have hmem : ∀ j, j ∈ t ↔ ∃ x ∈ σ.carrier, x.val = j := by simp only [ge_iff_le, Finset.mem_sort,
      Finset.mem_image, implies_true, t]
  have hlt : ∀ x ∈ t, x < c.n := fun j hj ↦ by
    obtain ⟨x, -, rfl⟩ := (hmem j).mp hj
    exact x.lt
  have hset : c.maskSet (tmask t) = σ.carrier := by
    ext x
    rw [mem_maskSet_tmask, hmem]
    exact ⟨fun ⟨y, hy, he⟩ ↦ val_injective he ▸ hy, fun h ↦ ⟨x, h, rfl⟩⟩
  have hgt : t.Pairwise (· > ·) :=
    ((Finset.pairwise_sort _ _).imp fun h ↦ h).and (Finset.sort_nodup _ _) |>.imp
      fun ⟨h₁, h₂⟩ ↦ lt_of_le_of_ne h₁ h₂.symm
  have hgood : Good c t := by
    refine hgt.imp_of_mem fun {a b} ha hb hab ↦ ⟨hab, ?_⟩
    obtain ⟨x, hx, rfl⟩ := (hmem a).mp ha
    obtain ⟨y, hy, rfl⟩ := (hmem b).mp hb
    rcases σ.isChain.total hx hy with h | h
    · exact absurd (Code.val_le_of_le h) (by omega)
    · exact Code.le_iff_testBit.mp h
  refine ⟨t, hgood, hlt, ?_, hset⟩
  rw [← card_maskSet hgood.nodup hlt, hset, σ.card_eq]

/-! ### Formal sums as chains -/

section Linear

variable (R : Type) [CommRing R]

/-- The basis vector of a mask, `0` unless its points form a chain with `L` points. -/
noncomputable def vecM (c : Code) (L m : ℕ) : ChainSpace R c.Space L := vec R L (c.maskSet m)

/-- The value of a formal sum of masks under a function of masks. -/
def fsum {M : Type*} [AddCommGroup M] (G : ℕ → M) (s : List (ℕ × ℤ)) : M :=
  (s.map fun p ↦ p.2 • G p.1).sum

/-- The chain of a formal sum of masks. -/
noncomputable def den (c : Code) (L : ℕ) (s : List (ℕ × ℤ)) : ChainSpace R c.Space L :=
  fsum (vecM R c L) s

variable {R}

section Fsum

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

@[simp] theorem fsum_nil : fsum G [] = 0 := rfl

@[simp] theorem fsum_cons (p : ℕ × ℤ) (s : List (ℕ × ℤ)) :
    fsum G (p :: s) = p.2 • G p.1 + fsum G s := by simp only [fsum, List.map_cons, List.sum_cons]

@[simp] theorem fsum_append (s s' : List (ℕ × ℤ)) : fsum G (s ++ s') = fsum G s + fsum G s' := by
  simp only [fsum, List.map_append, List.sum_append]

theorem fsum_scale (v : ℤ) (s : List (ℕ × ℤ)) : fsum G (scale v s) = v • fsum G s := by
  induction s with
  | nil => simp only [scale, lmap_eq, List.map_nil, fsum_nil, smul_zero]
  | cons p s ih =>
    simp only [scale, lmap_eq] at ih ⊢
    simp only [List.map_cons, fsum_cons, mul_smul, ih, smul_add]

theorem fsum_flatMap {α : Type*} (f : α → List (ℕ × ℤ)) (l : List α) :
    fsum G (l.flatMap f) = (l.map fun a ↦ fsum G (f a)).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.flatMap_cons, fsum_append, ih, List.map_cons, List.sum_cons]

theorem fsum_congr {G' : ℕ → M} {s : List (ℕ × ℤ)} (h : ∀ p ∈ s, G p.1 = G' p.1) :
    fsum G s = fsum G' s := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    simp only [fsum_cons]
    rw [h p (by simp), ih fun q hq ↦ h q (by simp [hq])]

theorem map_fsum {N : Type*} [AddCommGroup N] (f : M →+ N) (s : List (ℕ × ℤ)) :
    f (fsum G s) = fsum (fun m ↦ f (G m)) s := by
  induction s with
  | nil => simp only [fsum_nil, map_zero]
  | cons p s ih => simp only [fsum_cons, map_add, map_zsmul, ih]

theorem map_fsum_linear {S : Type*} [Semiring S] {M' N : Type*} [AddCommGroup M'] [Module S M']
    [AddCommGroup N] [Module S N] (f : M' →ₗ[S] N) (G : ℕ → M') (s : List (ℕ × ℤ)) :
    f (fsum G s) = fsum (fun m ↦ f (G m)) s := by
  induction s with
  | nil => simp only [fsum_nil, map_zero]
  | cons p s ih => simp only [fsum_cons, map_add, LinearMap.map_smul_of_tower, ih]

theorem sum_map_neg' {α : Type*} (l : List α) (F : α → M) :
    (l.map fun q ↦ -F q).sum = -(l.map F).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil, neg_zero]
  | cons a l ih => rw [List.map_cons, List.sum_cons, ih, List.map_cons, List.sum_cons, neg_add]

/-- The expansion of the formal sum checked by `rowOK`. -/
theorem fsum_rowTerms (H : ℕ → ℕ → List (List ℕ × ℤ)) (cls : List Cell) (L : ℕ)
    (σ : List ℕ) :
    fsum G (rowTerms H cls L σ) = G (tmask σ) + (-fsum G (bdTerms (H L (tmask σ))) +
      (-fsum (fun m ↦ fsum G (masks (H (L - 1) m))) (faces σ) +
        -(cls.map fun a ↦ a.φ (tmask σ) • fsum G (masks a.z)).sum)) := by
  simp only [rowTerms, lapp_eq, lbind_eq, fsum_cons, fsum_append, fsum_scale, fsum_flatMap,
    one_smul, neg_smul]
  rw [sum_map_neg', sum_map_neg']
  rfl

theorem fsum_eq_zero_of_isZero {s : List (ℕ × ℤ)} (h : isZero s = true) : fsum G s = 0 :=
  sum_eq_zero_of_isZero G h

end Fsum

/-! ### The checked identities, as propositions -/

/-- A formal sum of masks that vanishes in every abelian group, wherever its masks are sent. -/
def ZeroSum (s : List (ℕ × ℤ)) : Prop :=
  ∀ (M : Type) [AddCommGroup M] (G : ℕ → M), fsum G s = 0

theorem zeroSum_of_isZero {s : List (ℕ × ℤ)} (h : isZero s = true) : ZeroSum s :=
  fun _ _ G ↦ fsum_eq_zero_of_isZero G h

/-- The identity at the tuple `t` with `L` labels, and the validity of the tuples of `H t`. -/
def RowSound (c : Code) (H : ℕ → ℕ → List (List ℕ × ℤ)) (cls : List Cell) (L : ℕ)
    (t : List ℕ) : Prop :=
  validSum c (L + 1) (H L (tmask t)) = true ∧ ZeroSum (rowTerms H cls L t)

/-- `∂ z = v w`, the tuples of `z` being valid with `L` labels. -/
def ChainSound (c : Code) (z : List (List ℕ × ℤ)) (v : ℤ) (w : List (List ℕ × ℤ)) (L : ℕ) :
    Prop :=
  validSum c L z = true ∧ ZeroSum (lapp (bdTerms z) (scale (-v) (masks w)))

/-- `φ ∘ ∂ = v ψ` on the tuples with `L + 1` labels. -/
def CochainSound (c : Code) (φ : ℕ → ℤ) (v : ℤ) (ψ : ℕ → ℤ) (L : ℕ) : Prop :=
  ∀ ρ ∈ levelTuples c (L + 1), pairing φ (faces ρ) = v * ψ (tmask ρ)

/-- The relations of a block (see `Block.ok`). -/
def Block.Sound (c : Code) : Block → Prop
  | .free L a => ChainSound c a.z 0 [] L ∧ CochainSound c a.φ 0 (fun _ ↦ 0) L ∧
      pairing a.φ (masks a.z) = 1
  | .pair L v a b => v ≠ 0 ∧ ChainSound c a.z 0 [] L ∧ ChainSound c b.z v a.z (L + 1) ∧
      CochainSound c a.φ v b.φ L ∧ CochainSound c b.φ 0 (fun _ ↦ 0) (L + 1) ∧
      pairing a.φ (masks a.z) = 1

/-- The cells at level `L`. -/
def cls (C : Cert) (L : ℕ) : List Cell := lbind (Block.cellsAt L) C.blocks

/-- **A sound certificate**: the chains have fewer than `T` points, the identity holds at every
chain, and the blocks satisfy their relations. `Cert.ok` checks exactly this
(`Cert.sound_of_ok`); other checkers may establish it by other computations. -/
structure Cert.Sound (c : Code) (C : Cert) (T : ℕ) : Prop where
  top : ∀ t ∈ allTuples c, t.length < T
  rows : ∀ L < T, ∀ t ∈ levelTuples c L, RowSound c C.H (cls C L) L t
  blocks : ∀ B ∈ C.blocks, Block.Sound c B

theorem chainSound_of_chainOK {z w : List (List ℕ × ℤ)} {v : ℤ} {L : ℕ}
    (h : chainOK c z v w L = true) : ChainSound c z v w L := by
  rw [chainOK, Bool.and_eq_true] at h
  exact ⟨h.1, zeroSum_of_isZero h.2⟩

theorem cochainSound_of_cochainOK {φ ψ : ℕ → ℤ} {v : ℤ} {L : ℕ}
    (h : cochainOK c φ v ψ L = true) : CochainSound c φ v ψ L := by
  simp only [cochainOK, lall_eq, List.all_eq_true, isz_iff, sub_eq_zero] at h
  exact h

theorem Block.sound_of_ok {B : Block} (h : B.ok c = true) : B.Sound c := by
  cases B with
  | free L a =>
    simp only [Block.ok, Bool.and_eq_true, isz_iff, sub_eq_zero] at h
    exact ⟨chainSound_of_chainOK h.1.1, cochainSound_of_cochainOK h.1.2, h.2⟩
  | pair L v a b =>
    simp only [Block.ok, Bool.and_eq_true, Bool.not_eq_true', isz_iff, sub_eq_zero] at h
    refine ⟨fun hv ↦ ?_, chainSound_of_chainOK h.1.1.1.1.2, chainSound_of_chainOK h.1.1.1.2,
      cochainSound_of_cochainOK h.1.1.2, cochainSound_of_cochainOK h.1.2, h.2⟩
    have := h.1.1.1.1.1
    rw [hv] at this
    exact absurd this (by decide)

/-- `Cert.ok` establishes soundness. -/
theorem Cert.sound_of_ok {C : Cert} {T : ℕ} (h : Cert.ok c C T = true) : C.Sound c T := by
  simp only [Cert.ok, topOK, lall_eq, Bool.and_eq_true, List.all_eq_true, llen_eq,
    Nat.blt_eq, List.mem_range] at h
  refine ⟨h.1.1, fun L hL t ht ↦ ?_, fun B hB ↦ Block.sound_of_ok (h.2 B hB)⟩
  have := h.1.2 L hL
  simp only [identityOK, lall_eq, List.all_eq_true] at this
  have hrow := this t ht
  rw [rowOK, Bool.and_eq_true] at hrow
  exact ⟨hrow.1, zeroSum_of_isZero hrow.2⟩

theorem vecM_eq_single {L m : ℕ} (hch : IsChain (· ≤ ·) (c.maskSet m : Set c.Space))
    (hcard : (c.maskSet m).card = L) :
    vecM R c L m = Finsupp.single ⟨c.maskSet m, hch, hcard⟩ 1 :=
  vec_eq_single R (⟨c.maskSet m, hch, hcard⟩ : Chain c.Space L)

/-- The facts about a good tuple used below. -/
structure Tup (c : Code) (L : ℕ) (t : List ℕ) : Prop where
  good : Good c t
  lt : ∀ x ∈ t, x < c.n
  length : t.length = L

theorem Tup.erase {L : ℕ} {t : List ℕ} (ht : Tup c (L + 1) t) {x : ℕ} (hx : x ∈ t) :
    Tup c L (t.erase x) :=
  ⟨ht.good.erase x, fun y hy ↦ ht.lt y (List.mem_of_mem_erase hy), by
    rw [List.length_erase_of_mem hx, ht.length]; rfl⟩

theorem Tup.of_validSum {p : ℕ} {s : List (List ℕ × ℤ)} (h : validSum c p s = true) :
    ∀ q ∈ s, Tup c p q.1 := by
  intro q hq
  simp only [validSum, lall_eq, List.all_eq_true, Bool.and_eq_true, llen_eq] at h
  obtain ⟨h₁, h₂⟩ := h q hq
  exact ⟨(good_of_validT h₁).1, (good_of_validT h₁).2, Nat.eq_of_beq_eq_true h₂⟩

/-- The boundary of the chain of a good tuple is the formal sum of its faces. -/
theorem boundary_vecM {L : ℕ} {t : List ℕ} (ht : Tup c (L + 1) t) :
    boundary R c.Space L (vecM R c (L + 1) (tmask t)) = fsum (vecM R c L) (faces t) := by
  have hgt : t.Pairwise (· > ·) := ht.good.imp (·.1)
  have hcard : (c.maskSet (tmask t)).card = L + 1 := by
    rw [card_maskSet ht.good.nodup ht.lt, ht.length]
  rw [vecM, boundary_vec R ht.good.isChain hcard, fsum, sum_faces _ t hgt]
  refine Finset.sum_bij (fun x _ ↦ x.val) (fun x hx ↦ by simpa using hx)
    (fun _ _ _ _ h ↦ val_injective h)
    (fun y hy ↦ ⟨⟨y, ht.lt y (by simpa using hy)⟩, by simpa using hy, rfl⟩) fun x hx ↦ ?_
  have hx' : x.val ∈ t := mem_maskSet_tmask.mp hx
  have herase : (c.maskSet (tmask t)).erase x = c.maskSet (tmask (t.erase x.val)) := by
    ext y
    rw [Finset.mem_erase, mem_maskSet_tmask, mem_maskSet_tmask,
      ht.good.nodup.mem_erase_iff]
    exact and_congr_left' ⟨fun h he ↦ h (val_injective he), fun h he ↦ h (he ▸ rfl)⟩
  have hcount : ∀ {_ : DecidablePred (· < x)},
      ((c.maskSet (tmask t)).filter (· < x)).card = (t.filter (· < x.val)).length := by
    intro _
    rw [← Finset.card_image_of_injective _ val_injective,
      ← List.toFinset_card_of_nodup (ht.good.nodup.filter _)]
    congr 1
    ext j
    simp only [Finset.mem_image, Finset.mem_filter, mem_maskSet_tmask, List.mem_toFinset,
      List.mem_filter, decide_eq_true_eq]
    constructor
    · rintro ⟨y, ⟨hy, hyx⟩, rfl⟩
      exact ⟨hy, (ht.good.lt_iff hx' hy).mp hyx⟩
    · rintro ⟨hj, hjx⟩
      exact ⟨⟨j, ht.lt j hj⟩, ⟨hj, (ht.good.lt_iff hx' hj).mpr hjx⟩, rfl⟩
  rw [sign, hcount, ← Int.cast_smul_eq_zsmul R]
  push_cast
  congr 1
  rw [vecM]
  congr 1
  convert herase

theorem den_bdTerms {L : ℕ} {s : List (List ℕ × ℤ)} (hs : validSum c (L + 1) s) :
    den R c L (bdTerms s) = boundary R c.Space L (den R c (L + 1) (masks s)) := by
  replace hs := Tup.of_validSum hs
  induction s with
  | nil => simp only [den, bdTerms, lbind, fsum_nil, masks, lmap, map_zero]
  | cons p s ih =>
    have ih := ih fun q hq ↦ hs q (List.mem_cons_of_mem _ hq)
    simp only [den, bdTerms, masks, lbind_eq, lmap_eq] at ih ⊢
    rw [List.flatMap_cons, fsum_append, ih, List.map_cons, fsum_cons, map_add, map_zsmul,
      boundary_vecM (hs p (by simp)),
      show (faces p.1).map (fun q ↦ (q.1, p.2 * q.2)) = scale p.2 (faces p.1) by simp [scale],
      fsum_scale]

theorem tmask_lt_of_Tup {L : ℕ} {t : List ℕ} (ht : Tup c L t) :
    ∀ j, (tmask t).testBit j = true → j < c.n := testBit_tmask_lt ht.lt

/-! ### The maps of a certificate -/

variable (R)

/-- The homotopy of a certificate. -/
noncomputable def hMap (C : Cert) (L : ℕ) :
    ChainSpace R c.Space L →ₗ[R] ChainSpace R c.Space (L + 1) :=
  Finsupp.linearCombination R fun σ ↦ den R c (L + 1) (masks (C.H L (cm σ.carrier)))

/-- The cochain of a function of masks. -/
noncomputable def cochain (φ : ℕ → ℤ) (L : ℕ) : ChainSpace R c.Space L →ₗ[R] R :=
  Finsupp.linearCombination R fun σ ↦ (φ (cm σ.carrier) : R)

/-- The chain of a formal sum of tuples. -/
noncomputable def cycle (L : ℕ) (z : List (List ℕ × ℤ)) : ChainSpace R c.Space L :=
  den R c L (masks z)

/-- The term `φ_a(σ) z_a` of a cell. -/
noncomputable def cellTerm (L : ℕ) (a : Cell) :
    ChainSpace R c.Space L →ₗ[R] ChainSpace R c.Space L :=
  (cochain R a.φ L).smulRight (cycle R L a.z)

variable {R}

theorem hMap_vecM (C : Cert) {L : ℕ} {t : List ℕ} (ht : Tup c L t) :
    hMap R C L (vecM R c L (tmask t)) = den R c (L + 1) (masks (C.H L (tmask t))) := by
  have hcard : (c.maskSet (tmask t)).card = L := by
    rw [card_maskSet ht.good.nodup ht.lt, ht.length]
  rw [vecM_eq_single ht.good.isChain hcard, hMap, Finsupp.linearCombination_single, one_smul,
    cm_maskSet (tmask_lt_of_Tup ht)]

theorem cochain_vecM (φ : ℕ → ℤ) {L : ℕ} {t : List ℕ} (ht : Tup c L t) :
    cochain R φ L (vecM R c L (tmask t)) = φ (tmask t) := by
  have hcard : (c.maskSet (tmask t)).card = L := by
    rw [card_maskSet ht.good.nodup ht.lt, ht.length]
  rw [vecM_eq_single ht.good.isChain hcard, cochain, Finsupp.linearCombination_single,
    one_smul, cm_maskSet (tmask_lt_of_Tup ht)]

theorem vecM_tuple {L : ℕ} (σ : Chain c.Space L) {t : List ℕ} (_ht : Tup c L t)
    (hσ : c.maskSet (tmask t) = σ.carrier) : vecM R c L (tmask t) = Finsupp.single σ 1 := by
  rw [vecM, hσ, vec_eq_single]

/-- A function of masks summed over the faces of a good tuple only sees chains. -/
theorem fsum_faces_congr {M : Type*} [AddCommGroup M] {G G' : ℕ → M} {L : ℕ} {t : List ℕ}
    (ht : Tup c (L + 1) t) (h : ∀ x ∈ t, G (tmask (t.erase x)) = G' (tmask (t.erase x))) :
    fsum G (faces t) = fsum G' (faces t) :=
  fsum_congr G fun q hq ↦ by
    obtain ⟨x, hx, hq⟩ := exists_of_mem_faces ht.good.nodup hq
    rw [hq, h x hx]

theorem hMap_boundary_vecM (C : Cert) {k : ℕ} {t : List ℕ} (ht : Tup c (k + 1) t) :
    hMap R C k (boundary R c.Space k (vecM R c (k + 1) (tmask t))) =
      fsum (fun m ↦ den R c (k + 1) (masks (C.H k m))) (faces t) := by
  rw [boundary_vecM ht, map_fsum_linear]
  exact fsum_faces_congr ht fun x hx ↦ hMap_vecM C (ht.erase hx)

theorem cochain_boundary_vecM (φ : ℕ → ℤ) {k : ℕ} {t : List ℕ} (ht : Tup c (k + 1) t) :
    cochain R φ k (boundary R c.Space k (vecM R c (k + 1) (tmask t))) =
      (pairing φ (faces t) : R) := by
  rw [boundary_vecM ht, map_fsum_linear]
  rw [fsum_faces_congr (G' := fun m ↦ (φ m : R)) ht fun x hx ↦ cochain_vecM φ (ht.erase hx)]
  induction faces t with
  | nil => simp only [fsum_nil, pairing, Int.cast_zero]
  | cons p s ih =>
    simp only [fsum_cons, ih]
    simp only [zsmul_eq_mul, pairing, Int.cast_add, Int.cast_mul]

theorem cochain_cycle (φ : ℕ → ℤ) {L : ℕ} {z : List (List ℕ × ℤ)} (hz : validSum c L z) :
    cochain R φ L (cycle (c := c) R L z) = (pairing φ (masks z) : R) := by
  replace hz := Tup.of_validSum hz
  rw [cycle, den, map_fsum_linear, masks, lmap_eq]
  induction z with
  | nil => simp only [List.map_nil, fsum_nil, pairing, Int.cast_zero]
  | cons p z ih =>
    simp only [List.map_cons, fsum_cons]
    rw [cochain_vecM φ (hz p (by simp)), ih fun q hq ↦ hz q (List.mem_cons_of_mem _ hq)]
    simp only [zsmul_eq_mul, pairing, Int.cast_add, Int.cast_mul]

/-! ### The identity -/

/-- The identity checked at one tuple, as an identity of chains. -/
theorem row_identity (C : Cert) {L : ℕ} (cls : List Cell) {t : List ℕ}
    (hrow : RowSound c C.H cls L t) :
    vecM R c L (tmask t) = den R c L (bdTerms (C.H L (tmask t))) +
      fsum (fun m ↦ den R c L (masks (C.H (L - 1) m))) (faces t) +
      (cls.map fun a ↦ a.φ (tmask t) • cycle R L a.z).sum := by
  have h := hrow.2 _ (vecM R c L)
  rw [fsum_rowTerms] at h
  simp only [den, cycle]
  rw [← sub_eq_zero, ← h]
  abel

theorem exists_levelTuple {L : ℕ} (σ : Chain c.Space L) :
    ∃ t, Tup c L t ∧ t ∈ levelTuples c L ∧ c.maskSet (tmask t) = σ.carrier := by
  obtain ⟨t, hg, hlt, hlen, hσ⟩ := exists_tuple σ
  exact ⟨t, ⟨hg, hlt, hlen⟩, mem_levelTuples.mpr ⟨mem_allTuples hg hlt, hlen⟩, hσ⟩

theorem cellTerm_single (L : ℕ) (a : Cell) {t : List ℕ} (ht : Tup c L t) (σ : Chain c.Space L)
    (hσ : c.maskSet (tmask t) = σ.carrier) :
    cellTerm R L a (Finsupp.single σ 1) = a.φ (tmask t) • cycle R L a.z := by
  rw [← vecM_tuple σ ht hσ, cellTerm, LinearMap.smulRight_apply, cochain_vecM a.φ ht,
    Int.cast_smul_eq_zsmul]

theorem list_sum_apply {L L' : ℕ} (l : List (ChainSpace R c.Space L →ₗ[R] ChainSpace R c.Space L'))
    (x : ChainSpace R c.Space L) : l.sum x = (l.map fun f ↦ f x).sum := by
  induction l with
  | nil => simp only [List.sum_nil, LinearMap.zero_apply, List.map_nil]
  | cons f l ih => simp only [List.sum_cons, LinearMap.add_apply, ih, List.map_cons]

theorem cells_single (C : Cert) {L : ℕ} {t : List ℕ} (ht : Tup c L t) (σ : Chain c.Space L)
    (hσ : c.maskSet (tmask t) = σ.carrier) :
    ((cls C L).map (cellTerm R L)).sum (Finsupp.single σ 1) =
      ((cls C L).map fun a ↦ a.φ (tmask t) • cycle R L a.z).sum := by
  rw [list_sum_apply, List.map_map]
  exact congrArg List.sum (List.map_congr_left fun a _ ↦ cellTerm_single L a ht σ hσ)

/-- **The identity at levels `k + 1`**: `id = ∂ h + h ∂ + Σ_a φ_a(·) z_a`. -/
theorem identity_succ (C : Cert) {k : ℕ}
    (h : ∀ t ∈ levelTuples c (k + 1), RowSound c C.H (cls C (k + 1)) (k + 1) t) :
    boundary R c.Space (k + 1) ∘ₗ hMap R C (k + 1) + hMap R C k ∘ₗ boundary R c.Space k +
      ((cls C (k + 1)).map (cellTerm R (k + 1))).sum = LinearMap.id := by
  refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
  obtain ⟨t, ht, htl, hσ⟩ := exists_levelTuple σ
  have hrow := h t htl
  have hid := row_identity (R := R) C (cls C (k + 1)) hrow
  rw [Nat.add_sub_cancel] at hid
  simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    Finsupp.lsingle_apply, LinearMap.id_coe, id_eq]
  rw [cells_single C ht σ hσ, ← vecM_tuple σ ht hσ, hMap_vecM C ht, hMap_boundary_vecM C ht,
    ← den_bdTerms hrow.1]
  exact hid.symm

/-- **The identity at level `0`**: `id = ∂ h + Σ_a φ_a(·) z_a`. -/
theorem identity_zero (C : Cert) (h : ∀ t ∈ levelTuples c 0, RowSound c C.H (cls C 0) 0 t) :
    boundary R c.Space 0 ∘ₗ hMap R C 0 + ((cls C 0).map (cellTerm R 0)).sum = LinearMap.id := by
  refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
  obtain ⟨t, ht, htl, hσ⟩ := exists_levelTuple σ
  have hrow := h t htl
  have hid := row_identity (R := R) C (cls C 0) hrow
  have ht0 : t = [] := List.eq_nil_of_length_eq_zero ht.length
  rw [ht0, faces_nil, fsum_nil, add_zero, ← ht0] at hid
  simp only [LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
    Finsupp.lsingle_apply, LinearMap.id_coe, id_eq]
  rw [cells_single C ht σ hσ, ← vecM_tuple σ ht hσ, hMap_vecM C ht, ← den_bdTerms hrow.1]
  exact hid.symm

/-! ### The relations of the blocks -/

theorem cochain_comp_boundary {φ ψ : ℕ → ℤ} {v : ℤ} {M : ℕ} (h : CochainSound c φ v ψ M) :
    cochain R φ M ∘ₗ boundary R c.Space M = (v : R) • cochain R ψ (M + 1) := by
  refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
  obtain ⟨t, ht, htl, hσ⟩ := exists_levelTuple σ
  simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
    LinearMap.smul_apply]
  rw [← vecM_tuple σ ht hσ, cochain_boundary_vecM φ ht, cochain_vecM ψ ht, h t htl]
  push_cast
  rfl

theorem boundary_cycle {z w : List (List ℕ × ℤ)} {v : ℤ} {L : ℕ}
    (h : ChainSound c z v w (L + 1)) :
    boundary R c.Space L (cycle R (L + 1) z) = (v : R) • cycle R L w := by
  have h0 := h.2 _ (vecM R c L)
  rw [lapp_eq, fsum_append, fsum_scale] at h0
  change den R c L (bdTerms z) + _ = 0 at h0
  rw [den_bdTerms h.1, neg_smul, add_neg_eq_zero] at h0
  rw [cycle, h0, cycle, den, Int.cast_smul_eq_zsmul]

end Linear

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyCertFastSound
section _Consolidated_007

/-!
# Soundness of the fast homology checks

A fast certificate `F` for a poset code `c` that passes `FCert.ok` gives a sound certificate in the
sense of `TopologyByExample.Wip.FiniteT0FullHomologyCertHodge` (`FCert.sound`), so all the
consequences for homology drawn in `TopologyByExample.Wip.FiniteT0FullHomologyCertClass` and
`TopologyByExample.Wip.FiniteT0FullHomologyCertTorsion` apply to it.

The certificate of `F` (`FCert.toCert`) sends the mask of the chain with index `i` (its position in
`levelTuples c L`, `idxOf`) to the row `i` of the homotopy, and each cell to the cycle and cochain
it lists. The proof translates every check on indices into the corresponding statement on masks:

* `zeroSum_of_ev`, the digits argument: a formal sum of indices `Σ c_t e_{j_t}` with
  `Σ c_t 2 ^ (W j_t) = 0` and `Σ |c_t| < 2 ^ W` vanishes, wherever the indices are sent;
* `rowEv_eq`: the packed value computed by the kernel is that of the terms `rowIdx`;
* `fsum_rowTerms_toCert`: the terms of the identity of `FCert.toCert` at a chain are those of
  `rowIdx`, with indices sent to masks;
* `cls_toCert`: the cells of `FCert.toCert` at a level are those listed by `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

/-! ### The list functions -/

section Lists

variable {α β γ : Type}

@[simp] theorem lzip_eq (l : List α) (m : List β) : lzip l m = l.zip m := by
  induction l generalizing m with
  | nil => rfl
  | cons a l ih => cases m <;> simp [lzip, ← ih]

theorem lget_eq (d : α) (l : List α) (i : ℕ) : lget d l i = l.getD i d := by
  induction l generalizing i with
  | nil => rfl
  | cons a l ih =>
    cases i with
    | zero => rfl
    | succ n => exact (ih n).trans (by simp)

theorem allBelow_iff {n : ℕ} {p : ℕ → Bool} : allBelow n p = true ↔ ∀ i < n, p i = true := by
  induction n with
  | zero => simp only [allBelow, Nat.rec_zero, not_lt_zero, IsEmpty.forall_iff, implies_true]
  | succ n ih =>
    change (p n && allBelow n p) = true ↔ _
    rw [Bool.and_eq_true, ih]
    constructor
    · rintro ⟨h₁, h₂⟩ i hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      exacts [h₂ i hi, h₁]
    · exact fun h ↦ ⟨h n (by omega), fun i hi ↦ h i (by omega)⟩

theorem allBelow_zero {p : ℕ → Bool} : allBelow 0 p = true := rfl

theorem allBelow_succ {n : ℕ} {p : ℕ → Bool} (h : p n = true) (h' : allBelow n p = true) :
    allBelow (n + 1) p = true := by
  change (p n && allBelow n p) = true
  rw [h, h']
  rfl

theorem lallIdx_iff {p : ℕ → α → Bool} {l : List α} {s : ℕ} :
    lallIdx p l s = true ↔ ∀ (i : ℕ) (h : i < l.length), p (s + i) l[i] = true := by
  induction l generalizing s with
  | nil => simp only [lallIdx, List.length_nil, not_lt_zero, IsEmpty.forall_iff, implies_true]
  | cons a l ih =>
    change (p s a && lallIdx p l (s + 1)) = true ↔ _
    rw [Bool.and_eq_true, ih]
    constructor
    · rintro ⟨h₁, h₂⟩ i hi
      cases i with
      | zero => exact h₁
      | succ i =>
        have := h₂ i (by simpa using hi)
        rw [show s + (i + 1) = s + 1 + i by omega]
        exact this
    · intro h
      refine ⟨h 0 (by simp), fun i hi ↦ ?_⟩
      have := h (i + 1) (by simpa using hi)
      rw [show s + (i + 1) = s + 1 + i by omega] at this
      exact this

@[simp] theorem isum_eq (l : List ℤ) : isum l = l.sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [isum, Int.add_def, List.sum_cons, ← ih]

theorem sfold_eq (f : ℕ → ℤ) (s : List (ℕ × ℤ)) :
    sfold f s = (s.map fun p ↦ p.2 * f p.1).sum := by
  induction s with
  | nil => rfl
  | cons p s ih => simp only [sfold, Int.mul_def, Int.add_def, List.map_cons, List.sum_cons, ← ih]

theorem l1_eq (s : List (ℕ × ℤ)) : l1 s = (s.map fun p ↦ p.2.natAbs).sum := by
  induction s with
  | nil => rfl
  | cons p s ih => simp [l1, ← ih]

theorem eqTerms_eq {s t : List (ℕ × ℤ)} (h : eqTerms s t = true) : s = t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all [eqTerms]
  | cons p s ih =>
    cases t with
    | nil => simp only [eqTerms, Bool.false_eq_true] at h
    | cons q t =>
      change (Nat.beq p.1 q.1 && isz (Int.sub p.2 q.2) && eqTerms s t) = true at h
      simp only [Bool.and_eq_true, Nat.beq_eq, isz_iff] at h
      obtain ⟨⟨h₁, h₂⟩, h₃⟩ := h
      rw [ih h₃, Prod.ext h₁ (by change p.2 - q.2 = 0 at h₂; omega)]

theorem length_fldList (w n x : ℕ) : (fldList w n x).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact congrArg (· + 1) (ih _)

theorem length_alt (l : List ℕ) (s : ℤ) : (alt l s).length = l.length := by
  induction l generalizing s with
  | nil => rfl
  | cons a l ih => exact congrArg (· + 1) (ih _)

theorem natAbs_alt (l : List ℕ) {s : ℤ} (hs : s.natAbs = 1) : ∀ q ∈ alt l s, q.2.natAbs = 1 := by
  induction l generalizing s with
  | nil => simp only [alt, List.not_mem_nil, IsEmpty.forall_iff, implies_true]
  | cons a l ih =>
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact hs
    · exact ih (s := Int.neg s) (by rw [show Int.neg s = -s from rfl, Int.natAbs_neg]; exact hs)
        q hq

end Lists

/-! ### The digits argument -/

section Digits

theorem digits_eq_zero {B : ℤ} (hB : 0 < B) :
    ∀ (J : ℕ) (a : ℕ → ℤ), (∀ j, |a j| < B) → ∑ j ∈ Finset.range J, a j * B ^ j = 0 →
      ∀ j < J, a j = 0 := by
  intro J
  induction J with
  | zero => simp
  | succ J ih =>
    intro a ha hsum j hj
    set S := ∑ i ∈ Finset.range J, a (i + 1) * B ^ i
    have key : a 0 + B * S = 0 := by
      rw [← hsum, Finset.sum_range_succ', Finset.mul_sum, pow_zero, mul_one, add_comm]
      congr 1
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      ring
    have h0 : a 0 = 0 :=
      Int.eq_zero_of_abs_lt_dvd ⟨-S, by rw [mul_neg]; linarith⟩ (ha 0)
    have hrest : S = 0 := by
      rw [h0, zero_add] at key
      exact (mul_eq_zero.mp key).resolve_left hB.ne'
    cases j with
    | zero => exact h0
    | succ j => exact ih (fun i ↦ a (i + 1)) (fun i ↦ ha _) hrest j (by omega)

/-- The coefficient of the index `j` in a formal sum of indices. -/
def coefOf (s : List (ℕ × ℤ)) (j : ℕ) : ℤ := ((s.filter fun p ↦ p.1 = j).map (·.2)).sum

theorem abs_coefOf_le (s : List (ℕ × ℤ)) (j : ℕ) : |coefOf s j| ≤ (l1 s : ℤ) := by
  rw [l1_eq, coefOf]
  induction s with
  | nil => simp only [List.filter_nil, List.map_nil, List.sum_nil, abs_zero, CharP.cast_eq_zero,
      Std.le_refl]
  | cons p s ih =>
    simp only [List.filter_cons, List.map_cons, List.sum_cons, Nat.cast_add]
    split_ifs
    · simp only [List.map_cons, List.sum_cons]
      exact (abs_add_le _ _).trans (by rw [Int.abs_eq_natAbs]; exact add_le_add le_rfl ih)
    · exact ih.trans (by simp)

theorem coefOf_cons (p : ℕ × ℤ) (s : List (ℕ × ℤ)) (j : ℕ) :
    coefOf (p :: s) j = (if p.1 = j then p.2 else 0) + coefOf s j := by
  unfold coefOf
  rw [List.filter_cons]
  split_ifs with h₁ h₂ h₂ <;> simp_all

theorem sum_coefOf {M : Type*} [AddCommGroup M] (G : ℕ → M) (s : List (ℕ × ℤ)) (J : ℕ)
    (hJ : ∀ p ∈ s, p.1 < J) :
    (s.map fun p ↦ p.2 • G p.1).sum = ∑ j ∈ Finset.range J, coefOf s j • G j := by
  induction s with
  | nil => simp only [List.map_nil, List.sum_nil, coefOf, List.filter_nil, zero_smul,
      Finset.sum_const_zero]
  | cons p s ih =>
    rw [List.map_cons, List.sum_cons, ih fun q hq ↦ hJ q (List.mem_cons_of_mem _ hq)]
    simp only [coefOf_cons, add_smul, Finset.sum_add_distrib, ite_smul, zero_smul]
    rw [Finset.sum_ite_eq (Finset.range J) p.1 (fun j ↦ p.2 • G j)]
    simp only [Finset.mem_range, hJ p List.mem_cons_self, ↓reduceIte]

/-- **The digits argument.** A formal sum of indices whose packed value with width `W` vanishes
and whose `ℓ¹` norm is below `2 ^ W` vanishes, wherever its indices are sent. -/
theorem fsum_eq_zero_of_ev {W : ℕ} {s : List (ℕ × ℤ)} (hev : ev W s = 0) (hl1 : l1 s < 2 ^ W)
    {M : Type*} [AddCommGroup M] (G : ℕ → M) : fsum G s = 0 := by
  set J := (s.map Prod.fst).sum + 1
  have hJ : ∀ p ∈ s, p.1 < J := fun p hp ↦
    Nat.lt_succ_of_le (List.le_sum_of_mem (List.mem_map_of_mem hp))
  have hB : (0 : ℤ) < 2 ^ W := by positivity
  have hcoef : ∀ j, |coefOf s j| < 2 ^ W := fun j ↦
    (abs_coefOf_le s j).trans_lt (by exact_mod_cast hl1)
  have hzero := digits_eq_zero hB J (coefOf s) hcoef (by
    have := sum_coefOf (fun j ↦ ((2 : ℤ) ^ W) ^ j) s J hJ
    simp only [smul_eq_mul] at this
    rw [← this, ← hev, ev, sfold_eq]
    congr 1
    refine List.map_congr_left fun p _ ↦ ?_
    change p.2 * ((2 : ℤ) ^ W) ^ p.1 = p.2 * (((1 <<< (W * p.1)) : ℕ) : ℤ)
    rw [Nat.shiftLeft_eq, one_mul, ← pow_mul]
    norm_cast)
  rw [fsum, sum_coefOf G s J hJ]
  exact Finset.sum_eq_zero fun j hj ↦ by rw [hzero j (Finset.mem_range.mp hj), zero_smul]

theorem zeroSum_of_evZero {W : ℕ} {s : List (ℕ × ℤ)} (h : evZero W s = true) : ZeroSum s := by
  simp only [evZero, Bool.and_eq_true, isz_iff, Nat.blt_eq] at h
  exact fun _ _ G ↦ fsum_eq_zero_of_ev h.1 (by simpa only [pw, Nat.pow_eq] using h.2) G

end Digits

/-! ### Fields, signs and supports -/

theorem tb_eq (m j : ℕ) : tb m j = m.testBit j := by
  simp only [tb, Nat.shiftRight_eq', Nat.land_eq, Nat.and_one_is_mod, Nat.testBit,
      Nat.one_and_eq_mod_two, Nat.mod_two_bne_zero]
  rfl

theorem natAbs_sgnF (n : ℕ) : (sgnF n).natAbs = 1 := by
  unfold sgnF
  generalize Nat.beq (Nat.mod n 2) 0 = b
  cases b <;> rfl

theorem length_bdIdx (lv : FLevel) (L j : ℕ) : (bdIdx lv L j).length = L := by
  rw [bdIdx, length_alt, fldRange, length_fldList]

theorem natAbs_bdIdx {lv : FLevel} {L j : ℕ} : ∀ q ∈ bdIdx lv L j, q.2.natAbs = 1 :=
  natAbs_alt _ (natAbs_sgnF _)

theorem l1_of_natAbs_one {s : List (ℕ × ℤ)} (h : ∀ q ∈ s, q.2.natAbs = 1) : l1 s = s.length := by
  induction s with
  | nil => rfl
  | cons q s ih =>
    change q.2.natAbs + l1 s = s.length + 1
    rw [h q List.mem_cons_self, ih fun r hr ↦ h r (List.mem_cons_of_mem _ hr), Nat.add_comm]

theorem l1_bdIdx (lv : FLevel) (L j : ℕ) : l1 (bdIdx lv L j) = L := by
  rw [l1_of_natAbs_one natAbs_bdIdx, length_bdIdx]

theorem FCell.φ_of_not_tb {C : FCell} {f : ℕ} (h : tb C.supp f = false) : C.φ f = 0 := by
  simp only [φ, h, cond_eq_ite, Bool.false_eq_true, ↓reduceIte]

theorem tb_suppUnion {l : List FCell} {C : FCell} (hC : C ∈ l) {j : ℕ} (h : tb C.supp j = true) :
    tb (suppUnion l) j = true := by
  induction l with
  | nil => simp only [List.not_mem_nil] at hC
  | cons D l ih =>
    change tb (Nat.lor D.supp (suppUnion l)) j = true
    rw [tb_eq] at h ⊢
    rw [show Nat.lor D.supp (suppUnion l) = D.supp ||| suppUnion l from rfl, Nat.testBit_or]
    rcases List.mem_cons.mp hC with rfl | hC
    · simp only [h, Bool.true_or]
    · simp only [← tb_eq, ih hC, Bool.or_true]

/-! ### Sums of indices -/

section Sums

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

theorem sfold_eq_fsum (f : ℕ → ℤ) (s : List (ℕ × ℤ)) : sfold f s = fsum f s := by
  rw [sfold_eq, fsum]
  simp only [Int.zsmul_eq_mul]

theorem ev_eq_fsum (W : ℕ) (s : List (ℕ × ℤ)) : ev W s = fsum (unitv W) s :=
  sfold_eq_fsum _ _

theorem fsum_map_mul (a : ℤ) (s : List (ℕ × ℤ)) :
    fsum G (s.map fun q ↦ (q.1, a * q.2)) = a • fsum G s := by
  have := fsum_scale G a s
  simpa only [scale, lmap_eq] using this

theorem fsum_map_fst (f : ℕ → ℕ) (s : List (ℕ × ℤ)) :
    fsum G (s.map fun p ↦ (f p.1, p.2)) = fsum (fun j ↦ G (f j)) s := by
  simp only [fsum, List.map_map, Function.comp_def]

theorem fsum_bdIdxTerms (lv : FLevel) (L : ℕ) (s : List (ℕ × ℤ)) :
    fsum G (bdIdxTerms lv L s) = fsum (fun j ↦ fsum G (bdIdx lv (L + 1) j)) s := by
  simp only [bdIdxTerms, lbind_eq, lmap_eq, fsum_flatMap, fsum_map_mul]
  rfl

theorem fsum_bdTerms (z : List (List ℕ × ℤ)) :
    fsum G (bdTerms z) = (z.map fun p ↦ p.2 • fsum G (faces p.1)).sum := by
  simp only [bdTerms, lbind_eq, lmap_eq, fsum_flatMap, fsum_map_mul]

theorem fsum_rowIdx (lvP lv lvN : FLevel) (L i : ℕ) :
    fsum G (rowIdx lvP lv lvN L i) = G i + (-fsum (fun j ↦ fsum G (bdIdx lvN (L + 1) j))
      (hrow lv i) + (-fsum (fun f ↦ fsum G (hrow lvP f)) (bdIdx lv L i) +
        -(lv.cells.map fun C ↦ C.φ i • fsum G C.z).sum)) := by
  simp only [rowIdx, lapp_eq, lbind_eq, fsum_cons, fsum_append, fsum_scale, fsum_flatMap,
    fsum_bdIdxTerms, one_smul, neg_smul]
  rw [sum_map_neg', sum_map_neg']
  rfl

theorem rowEv_eq (W : ℕ) (lvP lv lvN : FLevel) (L i : ℕ) :
    rowEv W lvP lv lvN L i = ev W (rowIdx lvP lv lvN L i) := by
  rw [ev_eq_fsum, fsum_rowIdx]
  simp only [rowEv, sfold_eq_fsum, isum_eq, lmap_eq]
  have : (lv.cells.map fun C ↦ bif tb C.supp i then Int.mul (C.φ i) (fsum (unitv W) C.z)
      else 0) = lv.cells.map fun C ↦ C.φ i • fsum (unitv W) C.z := by
    refine List.map_congr_left fun C _ ↦ ?_
    cases h : tb C.supp i
    · simp only [FCell.φ_of_not_tb h, Int.mul_def, zero_mul, cond_eq_ite, Bool.false_eq_true,
        ↓reduceIte, Int.zsmul_eq_mul]
    · rfl
  rw [this]
  change unitv W i - fsum _ _ - fsum _ _ - _ = _
  abel

end Sums

theorem l1_append (s s' : List (ℕ × ℤ)) : l1 (s ++ s') = l1 s + l1 s' := by
  simp [l1_eq]

theorem l1_map_mul (a : ℤ) (s : List (ℕ × ℤ)) :
    l1 (s.map fun q ↦ (q.1, a * q.2)) = a.natAbs * l1 s := by
  simp only [l1_eq, List.map_map, Function.comp_def, Int.natAbs_mul, List.sum_map_mul_left]

theorem l1_scale (a : ℤ) (s : List (ℕ × ℤ)) : l1 (scale a s) = a.natAbs * l1 s := by
  simpa only [scale, lmap_eq] using l1_map_mul a s

theorem l1_flatMap {α : Type} (f : α → List (ℕ × ℤ)) (l : List α) :
    l1 (l.flatMap f) = (l.map fun a ↦ l1 (f a)).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [l1_append, ih]

theorem l1_sfold_le (f : ℕ → ℕ) (k : ℕ) (s : List (ℕ × ℤ)) (h : ∀ q ∈ s, f q.1 ≤ k) :
    (s.map fun q ↦ q.2.natAbs * f q.1).sum ≤ k * l1 s := by
  rw [l1_eq, ← List.sum_map_mul_left]
  exact List.sum_le_sum fun q hq ↦ by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (h q hq)

/-- The `ℓ¹` norm of the terms of the identity. -/
theorem l1_rowIdx (lvP lv lvN : FLevel) (L i : ℕ)
    (hP : ∀ q ∈ bdIdx lv L i, l1 (hrow lvP q.1) ≤ lvP.kh)
    (hφ : ∀ C ∈ lv.cells, (C.φ i).natAbs ≤ lv.kφ) :
    l1 (rowIdx lvP lv lvN L i) ≤ 1 + (L + 1) * l1 (hrow lv i) + L * lvP.kh +
      lv.kφ * l1 (lv.cells.flatMap FCell.z) := by
  have h₁ : l1 ((hrow lv i).flatMap fun p ↦ (bdIdx lvN (L + 1) p.1).map fun q ↦
      (q.1, p.2 * q.2)) = (L + 1) * l1 (hrow lv i) := by
    simp only [l1_flatMap, l1_map_mul, l1_bdIdx]
    rw [l1_eq, ← List.sum_map_mul_left]
    congr 1
    exact List.map_congr_left fun p _ ↦ Nat.mul_comm _ _
  have h₂ : l1 ((bdIdx lv L i).flatMap fun q ↦ scale (-q.2) (hrow lvP q.1)) ≤ L * lvP.kh := by
    rw [l1_flatMap]
    simp only [l1_scale, Int.natAbs_neg]
    calc _ ≤ lvP.kh * l1 (bdIdx lv L i) := l1_sfold_le (fun f ↦ l1 (hrow lvP f)) _ _ hP
      _ = L * lvP.kh := by rw [l1_bdIdx, Nat.mul_comm]
  have h₃ : l1 (lv.cells.flatMap fun C ↦ scale (-C.φ i) C.z) ≤
      lv.kφ * l1 (lv.cells.flatMap FCell.z) := by
    rw [l1_flatMap, l1_flatMap, ← List.sum_map_mul_left]
    refine List.sum_le_sum fun C hC ↦ ?_
    rw [l1_scale, Int.natAbs_neg]
    exact Nat.mul_le_mul_right _ (hφ C hC)
  change 1 + l1 _ ≤ _
  simp only [lapp_eq, lbind_eq, l1_append, l1_scale, bdIdxTerms, lmap_eq, Int.reduceNeg,
    Int.natAbs_neg, Int.natAbs_one, one_mul]
  omega

/-! ### The certificate of a fast certificate -/

/-- The tuple with index `j` among the chains with `L` points. -/
def tupAt (c : Code) (L j : ℕ) : List ℕ := (levelTuples c L).getD j []

/-- The index of the chain with mask `m` among the chains with `L` points. -/
def idxOf (c : Code) (L m : ℕ) : ℕ := (levelTuples c L).findIdx fun t ↦ tmask t == m

/-- The mask listed by a fast certificate for the chain with index `j` and `L` points. -/
def FCert.maskAt (F : FCert) (n L j : ℕ) : ℕ := fld n (F.lvl L).mt j

/-- The cell of `FCell` with `L` points: tuples for indices, a cochain of masks. -/
def FCell.toCell (C : FCell) (c : Code) (L : ℕ) : Cell :=
  ⟨C.z.map fun p ↦ (tupAt c L p.1, p.2), fun m ↦ C.φ (idxOf c L m)⟩

/-- The blocks of the cells of a fast certificate at level `L`: the free cells and the pairs with
first cell at level `L`. -/
def FCert.blocksAt (F : FCert) (c : Code) (L : ℕ) : List Block :=
  (F.lvl L).frees.map (fun C ↦ .free L (C.toCell c L)) ++
    ((F.lvl L).pairs.zip (F.lvl (L + 1)).bcells).map fun x ↦
      .pair L x.1.1 (x.1.2.toCell c L) (x.2.toCell c (L + 1))

/-- **The certificate of a fast certificate.** -/
def FCert.toCert (F : FCert) (c : Code) : Cert where
  H L m := (hrow (F.lvl L) (idxOf c L m)).map fun p ↦ (tupAt c (L + 1) p.1, p.2)
  blocks := (List.range F.levels.length).flatMap (F.blocksAt c)

/-! ### What the checks give -/

theorem FCert.lvl_of_le (F : FCert) {L : ℕ} (h : F.levels.length ≤ L) : F.lvl L = .empty := by
  rw [FCert.lvl, lget_eq, List.getD_eq_default _ _ h]

theorem FCert.lt_of_nl (F : FCert) {L : ℕ} (h : 0 < (F.lvl L).nl) : L < F.levels.length := by
  by_contra h'
  rw [F.lvl_of_le (by omega)] at h
  exact absurd h (by decide)

theorem FCert.rowsOK_iff {F : FCert} {L s n : ℕ} :
    F.rowsOK L s n = true ↔ ∀ k < n,
      fRowOK F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L (s + k) = true :=
  allBelow_iff

theorem FCert.rowsOK_append {F : FCert} {L s m n : ℕ} (h₁ : F.rowsOK L s m = true)
    (h₂ : F.rowsOK L (s + m) n = true) : F.rowsOK L s (m + n) = true := by
  rw [FCert.rowsOK_iff] at *
  intro k hk
  by_cases hkm : k < m
  · exact h₁ k hkm
  · have := h₂ (k - m) (by omega)
    rwa [show s + m + (k - m) = s + k by omega] at this

/-- `rowsOK_append` with the arithmetic left to the caller, to join chunks of rows checked
separately without unfolding `rowsOK` on numerals. -/
theorem FCert.rowsOK_join {F : FCert} {L s m s' n k : ℕ} (h₁ : F.rowsOK L s m = true)
    (h₂ : F.rowsOK L s' n = true) (hs : s + m = s') (hk : m + n = k) : F.rowsOK L s k = true := by
  subst hs hk
  exact FCert.rowsOK_append h₁ h₂

/-- The facts that the checks of the tuples give at one level. -/
structure Tables (c : Code) (F : FCert) (L : ℕ) : Prop where
  length : (levelTuples c L).length = (F.lvl L).nl
  mask : ∀ i < (F.lvl L).nl, tmask (tupAt c L i) = F.maskAt c.n L i
  lt : ∀ j i, j < i → i < (F.lvl L).nl → F.maskAt c.n L j < F.maskAt c.n L i
  faces : ∀ i < (F.lvl L).nl,
    faces (tupAt c L i) = (bdIdx (F.lvl L) L i).map fun q ↦ (F.maskAt c.n (L - 1) q.1, q.2)
  facesLt : ∀ i < (F.lvl L).nl, ∀ q ∈ bdIdx (F.lvl L) L i, q.1 < (F.lvl (L - 1)).nl

theorem tupAt_eq {c : Code} {L j : ℕ} (h : j < (levelTuples c L).length) :
    tupAt c L j = (levelTuples c L)[j] :=
  List.getD_eq_getElem _ _ h

theorem tables_of_tuplesOK {c : Code} {F : FCert} {L : ℕ}
    (h : tuplesOK c (F.lvl (L - 1)) (F.lvl L) L = true) : Tables c F L := by
  simp only [tuplesOK, Bool.and_eq_true, Nat.beq_eq, llen_eq, lallIdx_iff, Nat.zero_add] at h
  obtain ⟨hlen, h⟩ := h
  have key : ∀ i < (F.lvl L).nl, tupleOK c.n (F.lvl (L - 1)) (F.lvl L) L i (tupAt c L i) = true :=
    fun i hi ↦ by rw [tupAt_eq (by omega)]; exact h i (by omega)
  have hlt : ∀ i, i + 1 < (F.lvl L).nl → F.maskAt c.n L i < F.maskAt c.n L (i + 1) := by
    intro i hi
    have := key (i + 1) hi
    simp only [tupleOK, Bool.and_eq_true, Nat.blt_eq] at this
    exact this.1.1.2
  refine ⟨hlen, fun i hi ↦ ?_, fun j i hji hi ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · have := key i hi
    simp only [tupleOK, Bool.and_eq_true, Nat.beq_eq] at this
    exact this.1.1.1
  · induction i with
    | zero => omega
    | succ i ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hji with hji | rfl
      · exact (ih hji (by omega)).trans (hlt i hi)
      · exact hlt j hi
  · have := key i hi
    simp only [tupleOK, Bool.and_eq_true] at this
    have e := eqTerms_eq this.1.2
    rw [lmap_eq] at e
    exact e
  · have := key i hi
    simp only [tupleOK, Bool.and_eq_true, lall_eq, List.all_eq_true, Nat.blt_eq] at this
    exact this.2

theorem tables_of_le {c : Code} {F : FCert} {L : ℕ} (hL : F.levels.length ≤ L)
    (htop : ∀ t ∈ allTuples c, t.length < F.levels.length) : Tables c F L := by
  have hnl : (F.lvl L).nl = 0 := by rw [F.lvl_of_le hL]; rfl
  have hnil : levelTuples c L = [] := by
    refine List.eq_nil_iff_forall_not_mem.mpr fun t ht ↦ ?_
    have := mem_levelTuples.mp ht
    have := htop t this.1
    omega
  refine ⟨by rw [hnil, hnl]; rfl, ?_, ?_, ?_, ?_⟩ <;> intros <;> omega

section Sound

variable {c : Code} {F : FCert} (hF : F.ok c = true)
include hF

theorem FCert.top_of_ok : ∀ t ∈ allTuples c, t.length < F.levels.length := by
  simp only [FCert.ok, FCert.globalOK, topOK, Bool.and_eq_true, lall_eq, List.all_eq_true,
    Nat.blt_eq, llen_eq] at hF
  exact hF.1.1.1.1

theorem FCert.validT_of_ok : ∀ t ∈ allTuples c, validT c t = true := by
  simp only [FCert.ok, FCert.globalOK, Bool.and_eq_true, lall_eq, List.all_eq_true] at hF
  exact hF.1.1.1.2

theorem FCert.bcells_zero_of_ok : (F.lvl 0).bcells = [] := by
  simp only [FCert.ok, FCert.globalOK, Bool.and_eq_true, Nat.beq_eq, llen_eq,
    List.length_eq_zero_iff] at hF
  exact hF.1.1.2

theorem FCert.tables_of_ok (L : ℕ) : Tables c F L := by
  by_cases hL : L < F.levels.length
  · simp only [FCert.ok, FCert.globalOK, Bool.and_eq_true, allBelow_iff, llen_eq] at hF
    exact tables_of_tuplesOK (hF.1.2 L hL)
  · exact tables_of_le (by omega) (F.top_of_ok hF)

theorem FCert.levelOK_of_ok {L : ℕ} (hL : L < F.levels.length) : F.levelOK L = true := by
  simp only [FCert.ok, Bool.and_eq_true, allBelow_iff, llen_eq] at hF
  exact (hF.2 L hL).1

theorem FCert.rowOK_of_ok {L i : ℕ} (hi : i < (F.lvl L).nl) :
    fRowOK F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i = true := by
  have hL := F.lt_of_nl (by omega : 0 < (F.lvl L).nl)
  simp only [FCert.ok, Bool.and_eq_true, allBelow_iff, llen_eq] at hF
  have := FCert.rowsOK_iff.mp (hF.2 L hL).2 i hi
  rwa [Nat.zero_add] at this

theorem FCert.row_facts_of_ok {L i : ℕ} (hi : i < (F.lvl L).nl) :
    rowEv F.W (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i = 0 ∧
      l1 (hrow (F.lvl L) i) ≤ (F.lvl L).kh ∧ (∀ p ∈ hrow (F.lvl L) i, p.1 < (F.lvl (L + 1)).nl) ∧
      ∀ C ∈ (F.lvl L).cells, (C.φ i).natAbs ≤ (F.lvl L).kφ := by
  have := F.rowOK_of_ok hF hi
  simp only [fRowOK, Bool.and_eq_true, isz_iff, Nat.ble_eq, lall_eq, List.all_eq_true,
    Nat.blt_eq] at this
  exact ⟨this.1.1.1, this.1.1.2, this.1.2, this.2⟩

theorem FCert.cells_facts_of_ok {L : ℕ} (hL : L < F.levels.length) :
    (∀ C ∈ (F.lvl L).cells, ∀ p ∈ C.z, p.1 < (F.lvl L).nl) ∧
    (∀ C ∈ (F.lvl L).frees, chainEq F.W (F.lvl L) L C.z 0 [] = true ∧ sfold C.φ C.z = 1) ∧
    (∀ x ∈ (F.lvl L).pairs, x.1 ≠ 0 ∧ chainEq F.W (F.lvl L) L x.2.z 0 [] = true ∧
      sfold x.2.φ x.2.z = 1) ∧
    (F.lvl L).pairs.length = (F.lvl (L + 1)).bcells.length ∧
    ∀ x ∈ (F.lvl L).pairs.zip (F.lvl (L + 1)).bcells,
      chainEq F.W (F.lvl (L + 1)) (L + 1) x.2.z x.1.1 x.1.2.z = true := by
  have := F.levelOK_of_ok hF hL
  simp only [FCert.levelOK, cellsOK, zIdxOK, unitPairing, Bool.and_eq_true, lall_eq,
    List.all_eq_true, Nat.blt_eq, isz_iff, Nat.beq_eq, llen_eq, lzip_eq, Bool.not_eq_true'] at this
  obtain ⟨-, ⟨⟨⟨⟨h₁, h₂⟩, h₃⟩, h₄⟩, h₅⟩⟩ := this
  refine ⟨h₁, fun C hC ↦ ⟨(h₂ C hC).1, ?_⟩, fun x hx ↦ ⟨?_, (h₃ x hx).1.2, ?_⟩, h₄, h₅⟩
  · have := (h₂ C hC).2
    change sfold C.φ C.z - 1 = 0 at this
    omega
  · intro h0
    have := (h₃ x hx).1.1
    rw [h0] at this
    exact absurd this (by decide)
  · have := (h₃ x hx).2
    change sfold x.2.φ x.2.z - 1 = 0 at this
    omega

end Sound

/-! ### Translating indices to masks -/

section Translate

variable {c : Code} {F : FCert} {L : ℕ} (hT : Tables c F L)
include hT

theorem Tables.lt_length {i : ℕ} (hi : i < (F.lvl L).nl) : i < (levelTuples c L).length := by
  rw [hT.length]
  exact hi

theorem Tables.tupAt_mem {i : ℕ} (hi : i < (F.lvl L).nl) : tupAt c L i ∈ levelTuples c L := by
  rw [tupAt_eq (hT.lt_length hi)]
  exact List.getElem_mem _

theorem Tables.idxOf_maskAt {i : ℕ} (hi : i < (F.lvl L).nl) :
    idxOf c L (F.maskAt c.n L i) = i := by
  rw [idxOf, List.findIdx_eq (hT.lt_length hi)]
  refine ⟨?_, fun j hj ↦ ?_⟩
  · rw [← tupAt_eq (hT.lt_length hi), hT.mask i hi]
    simp only [BEq.rfl]
  · rw [← tupAt_eq (hT.lt_length (by omega)), hT.mask j (by omega)]
    simpa only [beq_eq_false_iff_ne, ne_eq] using (hT.lt j i hj hi).ne

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

theorem Tables.fsum_masks {s : List (ℕ × ℤ)} (hs : ∀ p ∈ s, p.1 < (F.lvl L).nl) :
    fsum G (masks (s.map fun p ↦ (tupAt c L p.1, p.2))) =
      fsum (fun j ↦ G (F.maskAt c.n L j)) s := by
  have : masks (s.map fun p ↦ (tupAt c L p.1, p.2)) =
      s.map fun p ↦ (tmask (tupAt c L p.1), p.2) := by
    simp only [masks, lmap_eq, List.map_map, Function.comp_def]
  rw [this, fsum_map_fst G fun j ↦ tmask (tupAt c L j)]
  exact fsum_congr _ fun p hp ↦ by rw [hT.mask _ (hs p hp)]

theorem Tables.fsum_bdTerms {s : List (ℕ × ℤ)} (hs : ∀ p ∈ s, p.1 < (F.lvl L).nl) :
    fsum G (bdTerms (s.map fun p ↦ (tupAt c L p.1, p.2))) =
      fsum (fun j ↦ fsum (fun f ↦ G (F.maskAt c.n (L - 1) f)) (bdIdx (F.lvl L) L j)) s := by
  rw [HomologyCert.fsum_bdTerms, List.map_map, fsum]
  congr 1
  refine List.map_congr_left fun p hp ↦ ?_
  simp only [Function.comp_apply]
  rw [hT.faces _ (hs p hp), fsum_map_fst G (F.maskAt c.n (L - 1))]

theorem Tables.H_toCert {i : ℕ} (hi : i < (F.lvl L).nl) :
    (F.toCert c).H L (F.maskAt c.n L i) =
      (hrow (F.lvl L) i).map fun p ↦ (tupAt c (L + 1) p.1, p.2) := by
  change (hrow (F.lvl L) (idxOf c L _)).map _ = _
  rw [hT.idxOf_maskAt hi]

end Translate

theorem pairing_eq_fsum (φ : ℕ → ℤ) (s : List (ℕ × ℤ)) : pairing φ s = fsum φ s := by
  induction s with
  | nil => rfl
  | cons p s ih =>
    change p.2 * φ p.1 + pairing φ s = _
    rw [ih, fsum_cons, smul_eq_mul]

theorem sfold_eq_zero {f : ℕ → ℤ} {s : List (ℕ × ℤ)} (h : ∀ q ∈ s, f q.1 = 0) : sfold f s = 0 := by
  rw [sfold_eq]
  exact List.sum_eq_zero fun x hx ↦ by
    obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hx
    rw [h q hq, mul_zero]

theorem hits_eq (u : ℕ) (fs : List (ℕ × ℤ)) : hits u fs = fs.any fun q ↦ tb u q.1 := by
  induction fs with
  | nil => rfl
  | cons q fs ih => simp only [hits, List.any_cons, ← ih]

theorem mem_cells {lv : FLevel} {C : FCell} :
    C ∈ lv.cells ↔ C ∈ lv.bcells ∨ C ∈ lv.frees ∨ ∃ v, (v, C) ∈ lv.pairs := by
  simp only [FLevel.cells, lmap_eq, lapp_eq, List.mem_append, List.mem_map, Prod.exists,
      exists_eq_right]

theorem beq_false_of_ne {M L : ℕ} (h : M ≠ L) : Nat.beq M L = false :=
  Bool.eq_false_iff.mpr fun e ↦ h (Nat.eq_of_beq_eq_true e)

theorem Block.cellsAt_free (M L : ℕ) (a : Cell) :
    (Block.free M a).cellsAt L = if M = L then [a] else [] := by
  by_cases h : M = L
  · subst h
    simp only [cellsAt, Nat.beq_refl, cond_eq_ite, ↓reduceIte]
  · simp only [cellsAt, beq_false_of_ne h, cond_eq_ite, Bool.false_eq_true, ↓reduceIte, h]

theorem Block.cellsAt_pair (M L : ℕ) (v : ℤ) (a b : Cell) :
    (Block.pair M v a b).cellsAt L = if M = L then [a] else if M + 1 = L then [b] else [] := by
  by_cases h : M = L
  · subst h
    simp only [cellsAt, Nat.beq_refl, cond_eq_ite, Nat.beq_eq, Nat.add_eq_left, one_ne_zero,
        ↓reduceIte]
  · by_cases h' : M + 1 = L
    · subst h'
      simp [Block.cellsAt, beq_false_of_ne h, Nat.beq_refl]
    · simp only [cellsAt, beq_false_of_ne h, beq_false_of_ne h', cond_eq_ite, Bool.false_eq_true,
        ↓reduceIte, h, h']

theorem flatMap_range {α : Type} (g : ℕ → List α) (L : ℕ) (hg : ∀ M, M ≠ L → M + 1 ≠ L → g M = [])
    (T : ℕ) : (List.range T).flatMap g =
      (if 0 < L ∧ L - 1 < T then g (L - 1) else []) ++ (if L < T then g L else []) := by
  induction T with
  | zero => simp only [List.range_zero, List.flatMap_nil, not_lt_zero, and_false, ↓reduceIte,
      List.append_nil]
  | succ T ih =>
    rw [List.range_succ, List.flatMap_append, ih, List.flatMap_singleton]
    by_cases h₁ : T = L
    · subst h₁
      by_cases h₀ : 0 < T
      · simp only [h₀, show T - 1 < T by omega, and_self, ↓reduceIte, lt_self_iff_false,
          List.append_nil, show T - 1 < T + 1 by omega, lt_add_iff_pos_right, Order.lt_one_iff]
      · simp only [h₀, tsub_lt_self_iff, Order.lt_one_iff, and_true, and_self, ↓reduceIte,
          lt_self_iff_false, List.append_nil, List.nil_append, Order.lt_add_one_iff,
          tsub_le_iff_right, le_add_iff_nonneg_right, zero_le, lt_add_iff_pos_right]
    · by_cases h₂ : T + 1 = L
      · subst h₂
        simp only [lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, add_tsub_cancel_right,
            lt_self_iff_false, and_false, ↓reduceIte, add_lt_iff_neg_left, not_lt_zero,
            List.append_nil, List.nil_append, lt_add_iff_pos_right, Order.lt_one_iff, and_self]
      · rw [hg T h₁ h₂, List.append_nil]
        congr 1
        · congr 1
          exact propext (and_congr_right fun _ ↦ by omega)
        · congr 1
          exact propext (by omega)

/-! ### Soundness -/

section Sound

variable {c : Code} {F : FCert} (hF : F.ok c = true)
include hF

omit hF in
theorem FCert.lt_of_mem_bcells {L : ℕ} {C : FCell} (hC : C ∈ (F.lvl L).bcells) :
    L < F.levels.length := by
  by_contra h
  rw [F.lvl_of_le (by omega)] at hC
  simp only [FLevel.empty, List.not_mem_nil] at hC

omit hF in
theorem flatMap_single {α β : Type} (f : α → β) (l : List α) :
    l.flatMap (fun a ↦ [f a]) = l.map f := by
  induction l <;> simp_all

omit hF in
theorem flatMap_nil {α β : Type} (l : List α) : l.flatMap (fun _ ↦ ([] : List β)) = [] := by
  simp only [List.flatMap_eq_nil_iff, implies_true]

omit hF in
theorem ite_of_pos {α : Type} {p : Prop} [Decidable p] {a b : α} (h : p) :
    (if p then a else b) = a := by
  simp only [h, ↓reduceIte]

omit hF in
theorem ite_of_neg {α : Type} {p : Prop} [Decidable p] {a b : α} (h : ¬p) :
    (if p then a else b) = b := by
  simp only [h, ↓reduceIte]

omit hF in
theorem FCert.flatMap_cellsAt (M L : ℕ) :
    (F.blocksAt c M).flatMap (Block.cellsAt L) =
      if M = L then (F.lvl M).frees.map (·.toCell c M) ++
        ((F.lvl M).pairs.zip (F.lvl (M + 1)).bcells).map (fun x ↦ x.1.2.toCell c M)
      else if M + 1 = L then
        ((F.lvl M).pairs.zip (F.lvl (M + 1)).bcells).map (fun x ↦ x.2.toCell c (M + 1))
      else [] := by
  simp only [FCert.blocksAt, List.flatMap_append, List.flatMap_map, Block.cellsAt_free,
    Block.cellsAt_pair]
  by_cases h : M = L
  · simp only [h, ↓reduceIte, flatMap_single]
  · by_cases h' : M + 1 = L
    · simp only [h, ↓reduceIte, flatMap_nil, h', flatMap_single, List.nil_append]
    · simp only [h, ↓reduceIte, flatMap_nil, h', List.append_nil]

/-- The cells of the certificate of `F` at a level are those listed by `F`. -/
theorem FCert.cls_toCert {L : ℕ} (hL : L < F.levels.length) :
    cls (F.toCert c) L = (F.lvl L).cells.map (·.toCell c L) := by
  have hlen := (F.cells_facts_of_ok hF hL).2.2.2.1
  rw [cls, lbind_eq, FCert.toCert, List.flatMap_assoc,
    flatMap_range _ L (fun M h₁ h₂ ↦ by rw [F.flatMap_cellsAt]; simp [h₁, h₂]), ite_of_pos hL,
    F.flatMap_cellsAt L L, ite_of_pos rfl]
  simp only [FLevel.cells, lapp_eq, lmap_eq, List.map_append, List.map_map]
  have hA : ((F.lvl L).pairs.zip (F.lvl (L + 1)).bcells).map (fun x ↦ x.1.2.toCell c L) =
      (F.lvl L).pairs.map ((·.toCell c L) ∘ Prod.snd) := by
    rw [show (fun x : (ℤ × FCell) × FCell ↦ x.1.2.toCell c L) =
      ((·.toCell c L) ∘ Prod.snd) ∘ Prod.fst from rfl, ← List.map_map, List.map_fst_zip hlen.le]
  rw [hA]
  by_cases h0 : L = 0
  · subst h0
    simp only [lt_self_iff_false, zero_tsub, false_and, ↓reduceIte, List.nil_append,
        F.bcells_zero_of_ok hF, List.map_nil]
  · obtain ⟨K, rfl⟩ : ∃ K, L = K + 1 := ⟨L - 1, by omega⟩
    have hK := (F.cells_facts_of_ok hF (by omega : K < F.levels.length)).2.2.2.1
    have hB : ((F.lvl K).pairs.zip (F.lvl (K + 1)).bcells).map (fun x ↦ x.2.toCell c (K + 1)) =
        (F.lvl (K + 1)).bcells.map (·.toCell c (K + 1)) := by
      rw [show (fun x : (ℤ × FCell) × FCell ↦ x.2.toCell c (K + 1)) =
        (·.toCell c (K + 1)) ∘ Prod.snd from rfl, ← List.map_map, List.map_snd_zip hK.ge]
    rw [ite_of_pos ⟨by omega, by omega⟩, Nat.add_sub_cancel, F.flatMap_cellsAt K (K + 1),
      ite_of_neg (by omega), ite_of_pos rfl, hB]

theorem FCert.validSum_map {L : ℕ} {s : List (ℕ × ℤ)} (hs : ∀ p ∈ s, p.1 < (F.lvl L).nl) :
    validSum c L (s.map fun p ↦ (tupAt c L p.1, p.2)) = true := by
  simp only [validSum, lall_eq, List.all_eq_true, List.mem_map, Bool.and_eq_true, Nat.beq_eq,
    llen_eq]
  rintro _ ⟨p, hp, rfl⟩
  have := mem_levelTuples.mp ((F.tables_of_ok hF L).tupAt_mem (hs p hp))
  exact ⟨F.validT_of_ok hF _ this.1, this.2⟩

/-- The terms of the identity of the certificate of `F` at a chain are those of `rowIdx`, sent
to masks. -/
theorem FCert.fsum_rowTerms_toCert {L i : ℕ} (hL : L < F.levels.length)
    (hi : i < (F.lvl L).nl) {M : Type*} [AddCommGroup M] (G : ℕ → M) :
    fsum G (rowTerms (F.toCert c).H (cls (F.toCert c) L) L (tupAt c L i)) =
      fsum (fun j ↦ G (F.maskAt c.n L j))
        (rowIdx (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i) := by
  have hT := F.tables_of_ok hF L
  obtain ⟨-, -, hidx, -⟩ := F.row_facts_of_ok hF hi
  have hz := (F.cells_facts_of_ok hF hL).1
  rw [fsum_rowTerms, fsum_rowIdx, hT.mask i hi, hT.H_toCert hi, F.cls_toCert hF hL]
  refine congrArg₂ (· + ·) rfl (congrArg₂ (· + ·) (congrArg Neg.neg ?_)
    (congrArg₂ (· + ·) (congrArg Neg.neg ?_) (congrArg Neg.neg ?_)))
  · rw [(F.tables_of_ok hF (L + 1)).fsum_bdTerms G hidx, Nat.add_sub_cancel]
  · rw [hT.faces i hi, fsum_map_fst _ (F.maskAt c.n (L - 1))]
    refine fsum_congr _ fun q hq ↦ ?_
    have hL0 : L ≠ 0 := by
      rintro rfl
      have h := length_bdIdx (F.lvl 0) 0 i
      rw [List.length_eq_zero_iff] at h
      rw [h] at hq
      simp only [List.not_mem_nil] at hq
    obtain ⟨K, rfl⟩ : ∃ K, L = K + 1 := ⟨L - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    have hq' : q.1 < (F.lvl K).nl := by
      have := hT.facesLt i hi q hq
      rwa [Nat.add_sub_cancel] at this
    rw [(F.tables_of_ok hF K).H_toCert hq']
    obtain ⟨-, -, hidx', -⟩ := F.row_facts_of_ok hF hq'
    exact hT.fsum_masks G hidx'
  · rw [List.map_map]
    congr 1
    refine List.map_congr_left fun C hC ↦ ?_
    simp only [Function.comp_apply, FCell.toCell]
    rw [hT.idxOf_maskAt hi]
    congr 1
    exact hT.fsum_masks G (hz C hC)

theorem FCert.rowSound {L : ℕ} (hL : L < F.levels.length) {t : List ℕ}
    (ht : t ∈ levelTuples c L) : RowSound c (F.toCert c).H (cls (F.toCert c) L) L t := by
  have hT := F.tables_of_ok hF L
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp ht
  have hi' : i < (F.lvl L).nl := hT.length ▸ hi
  rw [← tupAt_eq hi]
  obtain ⟨hev, -, hidx, hφ⟩ := F.row_facts_of_ok hF hi'
  refine ⟨?_, fun M _ G ↦ ?_⟩
  · rw [hT.mask i hi', hT.H_toCert hi']
    exact F.validSum_map hF hidx
  rw [F.fsum_rowTerms_toCert hF hL hi']
  refine fsum_eq_zero_of_ev (by rw [← rowEv_eq]; exact hev) ?_ _
  have hb := F.levelOK_of_ok hF hL
  simp only [FCert.levelOK, boundOK, Bool.and_eq_true, Nat.blt_eq, pw, lbind_eq] at hb
  have hP : ∀ q ∈ bdIdx (F.lvl L) L i, l1 (hrow (F.lvl (L - 1)) q.1) ≤ (F.lvl (L - 1)).kh :=
    fun q hq ↦ (F.row_facts_of_ok hF (hT.facesLt i hi' q hq)).2.1
  have := l1_rowIdx (F.lvl (L - 1)) (F.lvl L) (F.lvl (L + 1)) L i hP hφ
  have hkh := (F.row_facts_of_ok hF hi').2.1
  have := Nat.mul_le_mul_left (L + 1) hkh
  have hb' := hb.1.1
  change 1 + (L + 1) * (F.lvl L).kh + L * (F.lvl (L - 1)).kh +
    (F.lvl L).kφ * l1 ((F.lvl L).cells.flatMap FCell.z) < 2 ^ F.W at hb'
  omega

theorem FCert.chainSound_toCell {L : ℕ} {C : FCell} {v : ℤ} {w : List (ℕ × ℤ)}
    (hz : ∀ p ∈ C.z, p.1 < (F.lvl L).nl) (hw : ∀ p ∈ w, p.1 < (F.lvl (L - 1)).nl)
    (h : chainEq F.W (F.lvl L) L C.z v w = true) :
    ChainSound c (C.toCell c L).z v (w.map fun p ↦ (tupAt c (L - 1) p.1, p.2)) L := by
  refine ⟨F.validSum_map hF hz, fun M _ G ↦ ?_⟩
  have h0 := zeroSum_of_evZero h M (fun j ↦ G (F.maskAt c.n (L - 1) j))
  simp only [lapp_eq, lbind_eq, lmap_eq, fsum_append, fsum_flatMap, fsum_map_mul,
    fsum_scale] at h0 ⊢
  change fsum G (bdTerms (C.z.map fun p ↦ (tupAt c L p.1, p.2))) + _ = 0
  rw [(F.tables_of_ok hF L).fsum_bdTerms G hz, (F.tables_of_ok hF (L - 1)).fsum_masks G hw]
  exact h0

theorem FCert.cochainSound_toCell {L : ℕ} {C : FCell} {v : ℤ} {ψ : ℕ → ℤ}
    (h : ∀ r < (F.lvl (L + 1)).nl,
      sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = v * ψ (F.maskAt c.n (L + 1) r)) :
    CochainSound c (C.toCell c L).φ v ψ L := by
  intro ρ hρ
  have hT := F.tables_of_ok hF (L + 1)
  obtain ⟨r, hr, rfl⟩ := List.mem_iff_getElem.mp hρ
  have hr' : r < (F.lvl (L + 1)).nl := hT.length ▸ hr
  rw [← tupAt_eq hr, hT.faces r hr', hT.mask r hr', ← h r hr', pairing_eq_fsum,
    fsum_map_fst _ (F.maskAt c.n (L + 1 - 1)), sfold_eq_fsum]
  refine fsum_congr _ fun q hq ↦ ?_
  have := hT.facesLt r hr' q hq
  simp only [Nat.add_sub_cancel] at this ⊢
  exact congrArg C.φ ((F.tables_of_ok hF L).idxOf_maskAt this)

theorem FCert.cochain_facts {L : ℕ} (hL : L < F.levels.length) {r : ℕ}
    (hr : r < (F.lvl (L + 1)).nl) :
    (∀ C ∈ (F.lvl L).frees, sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = 0) ∧
    (∀ C ∈ (F.lvl L).bcells, sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = 0) ∧
    ∀ x ∈ (F.lvl L).pairs.zip (F.lvl (L + 1)).bcells,
      sfold x.1.2.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = x.1.1 * x.2.φ r := by
  have := F.levelOK_of_ok hF hL
  simp only [FCert.levelOK, fCochainOK, Bool.and_eq_true, allBelow_iff] at this
  have h := this.1.2 r hr
  cases hc : (hits (suppUnion (F.lvl L).cells) (bdIdx (F.lvl (L + 1)) (L + 1) r) ||
      tb (suppUnion (F.lvl (L + 1)).bcells) r)
  · simp only [Bool.or_eq_false_iff, hits_eq, List.any_eq_false] at hc
    have hzero : ∀ C ∈ (F.lvl L).cells, sfold C.φ (bdIdx (F.lvl (L + 1)) (L + 1) r) = 0 :=
      fun C hC ↦ sfold_eq_zero fun q hq ↦ FCell.φ_of_not_tb (by
        by_contra h'
        exact hc.1 q hq (tb_suppUnion hC (by simpa only [Bool.not_eq_false] using h')))
    refine ⟨fun C hC ↦ hzero C (mem_cells.mpr (Or.inr (Or.inl hC))),
      fun C hC ↦ hzero C (mem_cells.mpr (Or.inl hC)), fun x hx ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := List.of_mem_zip hx
    rw [hzero _ (mem_cells.mpr (Or.inr (Or.inr ⟨x.1.1, h₁⟩))), FCell.φ_of_not_tb (by
      by_contra h'
      exact absurd (tb_suppUnion h₂ (by simpa using h')) (by simp [hc.2])), mul_zero]
  · rw [hc] at h
    simp only [Bool.cond_true, cochainAt, cocycleAt, Bool.and_eq_true, lall_eq, List.all_eq_true,
      isz_iff, lzip_eq] at h
    refine ⟨h.1.1, h.1.2, fun x hx ↦ ?_⟩
    have := h.2 x hx
    change sfold x.1.2.φ _ - x.1.1 * x.2.φ r = 0 at this
    omega

theorem FCert.pairing_toCell {L : ℕ} {C : FCell} (hz : ∀ p ∈ C.z, p.1 < (F.lvl L).nl) :
    pairing (C.toCell c L).φ (masks (C.toCell c L).z) = sfold C.φ C.z := by
  have hT := F.tables_of_ok hF L
  rw [pairing_eq_fsum]
  change fsum _ (masks (C.z.map fun p ↦ (tupAt c L p.1, p.2))) = _
  rw [hT.fsum_masks _ hz, sfold_eq_fsum]
  exact fsum_congr _ fun p hp ↦ congrArg C.φ (hT.idxOf_maskAt (hz p hp))

theorem FCert.block_sound {B : Block} (hB : B ∈ (F.toCert c).blocks) : B.Sound c := by
  obtain ⟨L, hL, hB⟩ := List.mem_flatMap.mp hB
  rw [List.mem_range] at hL
  obtain ⟨hz, hfree, hpair, -, hzip⟩ := F.cells_facts_of_ok hF hL
  rcases List.mem_append.mp hB with hB | hB
  · obtain ⟨C, hC, rfl⟩ := List.mem_map.mp hB
    have hzC := hz C (mem_cells.mpr (Or.inr (Or.inl hC)))
    refine ⟨F.chainSound_toCell hF (w := []) hzC (by simp) (hfree C hC).1,
      F.cochainSound_toCell hF fun r hr ↦ ?_, ?_⟩
    · rw [zero_mul]
      exact (F.cochain_facts hF hL hr).1 C hC
    · rw [F.pairing_toCell hF hzC, (hfree C hC).2]
  · obtain ⟨⟨⟨v, a⟩, b⟩, hx, rfl⟩ := List.mem_map.mp hB
    obtain ⟨h₁, h₂⟩ := List.of_mem_zip hx
    obtain ⟨hv, ha, hpa⟩ := hpair _ h₁
    have hza := hz a (mem_cells.mpr (Or.inr (Or.inr ⟨v, h₁⟩)))
    have hL' := F.lt_of_mem_bcells h₂
    have hzb := (F.cells_facts_of_ok hF hL').1 b (mem_cells.mpr (Or.inl h₂))
    refine ⟨hv, F.chainSound_toCell hF (w := []) hza (by simp) ha, ?_,
      F.cochainSound_toCell hF fun r hr ↦ ?_, F.cochainSound_toCell hF fun r hr ↦ ?_, ?_⟩
    · have := F.chainSound_toCell hF (L := L + 1) (w := a.z) hzb
        (by simpa only [add_tsub_cancel_right, Prod.forall] using hza) (hzip _ hx)
      simp only [Nat.add_sub_cancel] at this
      exact this
    · rw [(F.cochain_facts hF hL hr).2.2 _ hx]
      exact congrArg (v * ·) (congrArg b.φ ((F.tables_of_ok hF (L + 1)).idxOf_maskAt hr)).symm
    · rw [zero_mul]
      have := F.lt_of_nl (L := L + 1 + 1) (by omega)
      exact (F.cochain_facts hF (L := L + 1) (by omega) hr).2.1 b h₂
    · rw [F.pairing_toCell hF hza, hpa]

/-- **Soundness of the fast checks.** A fast certificate that passes `FCert.ok` gives a sound
certificate, with as many levels as it lists. -/
theorem FCert.sound : (F.toCert c).Sound c F.levels.length :=
  ⟨F.top_of_ok hF, fun _ hL _ ht ↦ F.rowSound hF hL ht, fun _ hB ↦ F.block_sound hF hB⟩

end Sound

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_007

-- Source: TopologyByExample.Wip.FiniteT0FullHomologyRGluing
section _Consolidated_008

/-!
# Order chains compute singular homology with coefficients in any commutative ring

For a finite partial order `P` with the upper-set topology and a commutative ring `R`, the
comparison chain map `OrderHomologyR.comparison R P` from the chain complex of the order complex
of `P` with coefficients in `R` to the singular chain complex of `P` with coefficients in `R` is a
quasi-isomorphism (`OrderHomologyR.quasiIso_comparison`). Hence the singular homology of a finite
T₀ space with coefficients in `R` (in particular integral homology) is the simplicial homology of
the order complex of its specialization order (`OrderHomologyR.homologyIsoSingularHomology`).

The proof is the rational one of `TopologyByExample.Slices.FiniteT0.HomologyGluing`, with the
coefficients made general. It is modelled on McCord's local-to-global proof of his Theorem 2
(*Singular homology groups and homotopy groups of finite topological spaces*, Duke Math. J. 33
(1966), 465–474), which glues over the basis-like cover by minimal open sets using his Theorem 6;
here the gluing is done on chains with Mayer–Vietoris sequences instead. The base case
is a cone: if some point `a` is comparable to every point, adding `a` to the chains not containing
it, with the sign `(-1) ^ #{y ∈ s | y < a}`, is a contracting homotopy of the augmented complex
(`OrderHomologyR.orderComplexAcyclic_of_comparable`). The gluing step is the Mayer–Vietoris
sequence of order complexes for two subsets such that every chain lies in one of them
(`OrderHomologyR.orderMVShortExact`), which holds for arbitrary subsets, open or not.

## Main results

* `OrderHomologyR.orderComplexAcyclic_of_comparable`: the order complex of a partial order with a
  point comparable to every point is acyclic over any ring.
* `OrderHomologyR.orderMVShortExact`: the Mayer–Vietoris sequence of order complexes.
* `OrderHomologyR.quasiIso_comparison`: the comparison is a quasi-isomorphism.
* `OrderHomologyR.homologyIsoSingularHomology`: `Hₙ` of the order complex with coefficients in
  `R` is `Hₙ(P; R)`; `OrderHomologyR.intHomologyIsoSingularHomology` is the integral case.
* `OrderHomologyR.quasiIso_comparison_rat`: the rational statement, recovered as a special case.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomology (inclSub inclInterLeft inclInterRight inclInterLeft_trans inclInterRight_trans
  continuous_orderEmbedding isSmallSimplex_simplex subtypeWithin simplex comp_simplex)

variable (R : Type) [CommRing R]

/-! ### Cones -/

section Cone

variable {α : Type u} [PartialOrder α]

theorem sign_mul_self (s : Finset α) (x : α) : sign R s x * sign R s x = 1 := by
  unfold sign
  rw [← mul_pow, neg_one_mul, neg_neg, one_pow]

open Classical in
theorem sign_insert_self (a : α) (s : Finset α) : sign R (insert a s) a = sign R s a := by
  classical
  unfold sign
  rw [Finset.filter_insert, ite_eq_right (lt_irrefl a)]

open Classical in
theorem sign_insert_of_notMem {a : α} {s : Finset α} (has : a ∉ s) (x : α) :
    sign R (insert a s) x = if a < x then -sign R s x else sign R s x := by
  have h := sign_erase R (Finset.mem_insert_self a s) (y := x)
  rw [Finset.erase_insert has] at h
  split_ifs at h ⊢ with hax
  · rw [h, neg_neg]
  · exact h.symm

open Classical in
/-- The cone construction on chains with apex `a`: add `a`, with the sign
`(-1) ^ #{y ∈ s | y < a}`, to each chain `s` not containing it, and send the other chains to
`0`. -/
def coneHom (a : α) (k : ℕ) : ChainSpace R α k →ₗ[R] ChainSpace R α (k + 1) :=
  Finsupp.linearCombination R fun s ↦
    if a ∈ s.carrier then 0 else sign R s.carrier a • vec R (k + 1) (insert a s.carrier)

open Classical in
theorem coneHom_vec {a : α} {k : ℕ} {t : Finset α} (ht : IsChain (· ≤ ·) (t : Set α))
    (hk : t.card = k) :
    coneHom R a k (vec R k t) = if a ∈ t then 0 else sign R t a • vec R (k + 1) (insert a t) := by
  rw [show t = (⟨t, ht, hk⟩ : Chain α k).carrier from rfl, vec_eq_single, coneHom,
    Finsupp.linearCombination_single, one_smul]

open Classical in
theorem coneHom_single {a : α} {k : ℕ} (s : Chain α k) :
    coneHom R a k (Finsupp.single s 1) =
      if a ∈ s.carrier then 0 else sign R s.carrier a • vec R (k + 1) (insert a s.carrier) := by
  rw [← vec_eq_single, coneHom_vec R s.isChain s.card_eq]

open Classical in
theorem isChain_insert_of_comparable {a : α} (ha : ∀ x, a ≤ x ∨ x ≤ a) {t : Finset α}
    (ht : IsChain (· ≤ ·) (t : Set α)) : IsChain (· ≤ ·) ((insert a t : Finset α) : Set α) := by
  rw [Finset.coe_insert]
  exact ht.insert fun b _ _ ↦ ha b

theorem coneHom_homotopy_zero (a : α) : boundary R α 0 ∘ₗ coneHom R a 0 = LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.id_apply]
  have hs : s.carrier = ∅ := Finset.card_eq_zero.mp s.card_eq
  have h1 : sign R (∅ : Finset α) a = 1 := by simp only [sign, Finset.filter_empty,
      Finset.card_empty, pow_zero]
  have h2 : sign R ({a} : Finset α) a = 1 := by rw [← Finset.insert_empty, sign_insert_self, h1]
  rw [coneHom_single, hs, ite_eq_right (Finset.notMem_empty a), Finset.insert_empty, map_smul,
    boundary_vec R (by simp) (by simp), Finset.sum_singleton, Finset.erase_singleton, h1, h2,
    one_smul, one_smul, ← hs, vec_eq_single]

theorem coneHom_homotopy_succ {a : α} (ha : ∀ x, a ≤ x ∨ x ≤ a) (k : ℕ) :
    boundary R α (k + 1) ∘ₗ coneHom R a (k + 1) + coneHom R a k ∘ₗ boundary R α k =
      LinearMap.id := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
    LinearMap.id_apply]
  have hface (x : α) (hx : x ∈ s.carrier) : IsChain (· ≤ ·) ((s.carrier.erase x : Finset α) :
      Set α) := s.isChain.mono (by simp)
  have hcard (x : α) (hx : x ∈ s.carrier) : (s.carrier.erase x).card = k := by
    rw [Finset.card_erase_of_mem hx, s.card_eq, Nat.add_sub_cancel]
  by_cases has : a ∈ s.carrier
  · rw [coneHom_single, ite_eq_left has, map_zero, zero_add, boundary_single, map_sum,
      Finset.sum_eq_single_of_mem a has fun x hx hxa ↦ ?_]
    · rw [map_smul, coneHom_vec R (hface a has) (hcard a has),
        ite_eq_right (Finset.notMem_erase a _), Finset.insert_erase has, smul_smul,
        sign_erase R has, ite_eq_right (lt_irrefl a), sign_mul_self, one_smul, vec_eq_single]
    · rw [map_smul, coneHom_vec R (hface x hx) (hcard x hx),
        ite_eq_left (Finset.mem_erase.mpr ⟨Ne.symm hxa, has⟩), smul_zero]
  · have hcardi : (insert a s.carrier).card = k + 1 + 1 := by
      rw [Finset.card_insert_of_notMem has, s.card_eq]
    rw [coneHom_single, ite_eq_right has, map_smul,
      boundary_vec R (isChain_insert_of_comparable ha s.isChain) hcardi,
      Finset.sum_insert has, sign_insert_self, Finset.erase_insert has, boundary_single, map_sum,
      smul_add, smul_smul, sign_mul_self, one_smul, vec_eq_single, Finset.smul_sum, add_assoc,
      add_eq_left, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun x hx ↦ ?_
    have hxa : x ≠ a := fun h ↦ has (h ▸ hx)
    have hc : sign R s.carrier a * sign R (insert a s.carrier) x +
        sign R s.carrier x * sign R (s.carrier.erase x) a = 0 := by
      rw [sign_insert_of_notMem R has, sign_erase R hx]
      rcases ha x with h | h
      · have hlt : a < x := lt_of_le_of_ne h (Ne.symm hxa)
        rw [ite_eq_left hlt, ite_eq_right (not_lt_of_gt hlt)]
        ring
      · have hlt : x < a := lt_of_le_of_ne h hxa
        rw [ite_eq_right (not_lt_of_gt hlt), ite_eq_left hlt]
        ring
    rw [map_smul, coneHom_vec R (hface x hx) (hcard x hx),
      ite_eq_right fun h ↦ has (Finset.mem_of_mem_erase h), Finset.erase_insert_of_ne
      (Ne.symm hxa), smul_smul, smul_smul, ← add_smul, hc, zero_smul]

/-- **A cone is acyclic.** If some point of a partial order is comparable to every point, the
order complex is acyclic over any ring. -/
theorem orderComplexAcyclic_of_comparable {a : α} (ha : ∀ x, a ≤ x ∨ x ≤ a) :
    OrderComplexAcyclic R α :=
  .of_homotopy R (coneHom R a) (coneHom_homotopy_zero R a) (coneHom_homotopy_succ R ha)

/-- The order complex of a partial order with a least element is acyclic over any ring. -/
theorem orderComplexAcyclic_of_bot {a : α} (ha : ∀ x, a ≤ x) : OrderComplexAcyclic R α :=
  orderComplexAcyclic_of_comparable R fun x ↦ Or.inl (ha x)

/-- The order complex of a partial order with a greatest element is acyclic over any ring. -/
theorem orderComplexAcyclic_of_top {a : α} (ha : ∀ x, x ≤ a) : OrderComplexAcyclic R α :=
  orderComplexAcyclic_of_comparable R fun x ↦ Or.inr (ha x)

end Cone

/-! ### Degree zero and exactness -/

section DegreeZero

variable {P : Type u} [PartialOrder P]

/-- A chain map of `ℕ`-indexed complexes of `R`-modules is an isomorphism on `H₀` when every
`0`-chain of the target is the image of a `0`-chain up to a boundary, and a `0`-chain whose image
is a boundary is itself a boundary. -/
theorem quasiIsoAt_zero_of_surjective_mod_range {K L : ChainComplex (ModuleCat.{u} R) ℕ}
    (φ : K ⟶ L) (hsurj : ∀ y, ∃ x, y - φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom)
    (hrange : ∀ x, φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom →
      x ∈ LinearMap.range (K.d 1 0).hom) :
    QuasiIsoAt φ 0 := by
  have hp (M : ChainComplex (ModuleCat.{u} R) ℕ) (x : M.X 0) :
      M.pOpcycles 0 x = 0 ↔ x ∈ LinearMap.range (M.d 1 0).hom := by
    have h := (M.sc 0).moduleCat_pOpcycles_eq_zero_iff x
    have hprev : (ComplexShape.down ℕ).prev 0 = 1 := by simp only [ChainComplex.prev, zero_add]
    change _ ↔ x ∈ LinearMap.range (M.d ((ComplexShape.down ℕ).prev 0) 0).hom at h
    rwa [hprev] at h
  have hcomm (x : K.X 0) : HomologicalComplex.opcyclesMap φ 0 (K.pOpcycles 0 x) =
      L.pOpcycles 0 (φ.f 0 x) := by
    have := HomologicalComplex.p_opcyclesMap φ 0
    exact congr($this x)
  have hsurjK : Function.Surjective (K.pOpcycles 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  have hsurjL : Function.Surjective (L.pOpcycles 0) :=
    (ModuleCat.epi_iff_surjective _).mp inferInstance
  have hmono : Mono (HomologicalComplex.opcyclesMap φ 0) := by
    rw [ModuleCat.mono_iff_injective, injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨x, rfl⟩ := hsurjK z
    rw [hcomm, hp] at hz
    exact (hp K x).mpr (hrange x hz)
  have hepi : Epi (HomologicalComplex.opcyclesMap φ 0) := by
    rw [ModuleCat.epi_iff_surjective]
    intro z
    obtain ⟨y, rfl⟩ := hsurjL z
    obtain ⟨x, hx⟩ := hsurj y
    refine ⟨K.pOpcycles 0 x, ?_⟩
    rw [hcomm]
    have := (hp L _).mpr hx
    rw [map_sub, sub_eq_zero] at this
    exact this.symm
  have hiso : IsIso (HomologicalComplex.opcyclesMap φ 0) := isIso_of_mono_of_epi _
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have h := ChainComplex.isoHomologyι₀_inv_naturality φ
  have heq : HomologicalComplex.homologyMap φ 0 = K.isoHomologyι₀.hom ≫
      HomologicalComplex.opcyclesMap φ 0 ≫ L.isoHomologyι₀.inv := by
    rw [← h, Iso.hom_inv_id_assoc]
  rw [heq]
  infer_instance

/-- A chain map is an isomorphism on `H₀` when it is bijective in degree `0` and a `0`-chain whose
image is a boundary is itself a boundary. -/
theorem quasiIsoAt_zero_of_bijective {K L : ChainComplex (ModuleCat.{u} R) ℕ} (φ : K ⟶ L)
    (hbij : Function.Bijective (φ.f 0))
    (hrange : ∀ x, φ.f 0 x ∈ LinearMap.range (L.d 1 0).hom →
      x ∈ LinearMap.range (K.d 1 0).hom) :
    QuasiIsoAt φ 0 :=
  quasiIsoAt_zero_of_surjective_mod_range R φ (fun y ↦ by
    obtain ⟨x, rfl⟩ := hbij.2 y
    exact ⟨x, by rw [sub_self]; exact zero_mem _⟩) hrange

theorem exactAt_orderChainComplex_succ (h : OrderComplexAcyclic R P) (m : ℕ) :
    (orderChainComplex R P).ExactAt (m + 1) := by
  rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff_ker_sub_range]
  change LinearMap.ker ((orderChainComplex R P).d (m + 1) m).hom ≤
    LinearMap.range ((orderChainComplex R P).d (m + 2) (m + 1)).hom
  rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
  exact h.ker_le_range (m + 1)

/-- Conversely, exactness of the non-augmented complex in degree `m + 1` gives exactness of the
augmented complex there. -/
theorem ker_le_range_of_exactAt {m : ℕ} (h : (orderChainComplex R P).ExactAt (m + 1)) :
    LinearMap.ker (boundary R P (m + 1)) ≤ LinearMap.range (boundary R P (m + 2)) := by
  rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff_ker_sub_range] at h
  change LinearMap.ker ((orderChainComplex R P).d (m + 1) m).hom ≤
    LinearMap.range ((orderChainComplex R P).d (m + 2) (m + 1)).hom at h
  rwa [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom] at h

theorem exactAt_of_subsingleton {K : ChainComplex (ModuleCat.{u} R) ℕ} (n : ℕ)
    (h : Subsingleton (K.X n)) : K.ExactAt n := by
  rw [HomologicalComplex.exactAt_iff, ShortComplex.moduleCat_exact_iff]
  intro x _
  exact ⟨0, h.elim _ _⟩

theorem augmentation_concreteBoundary_zero {X : Type u} [TopologicalSpace X]
    (c : ConcreteChain R X 1) : augmentation R _ (concreteBoundary R X 0 c) = 0 := by
  have : augmentation R _ ∘ₗ concreteBoundary R X 0 = 0 := by
    refine Finsupp.lhom_ext' fun σ ↦ LinearMap.ext_ring ?_
    simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, mul_one, Fin.sum_univ_two,
        Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, Nat.mod_succ, pow_one,
        Finsupp.single_neg, map_add, augmentation_single, map_neg, add_neg_cancel,
        LinearMap.zero_comp, LinearMap.zero_apply]
  exact congr($this c)

theorem exactAt_concreteSingularChainComplex {X : Type u} [TopologicalSpace X] (n : ℕ)
    (h : Subsingleton (SingularHomology R X n)) :
    (concreteSingularChainComplex R X).ExactAt n := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology]
  exact (ModuleCat.isZero_of_subsingleton _).of_iso (singularHomologyIsoConcrete R X n).symm

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem augmentation_compareChain_zero (x : ChainSpace R P 1) :
    augmentation R _ (compareChain R P 0 x) = augmentation R _ x := by
  have : augmentation R _ ∘ₗ compareChain R P 0 = augmentation R _ := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    simp only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply,
        compareChain_single, augmentation_single]
  exact congr($this x)

/-- **Base case.** For a partial order with a least element, carrying the upper-set topology, the
comparison map from order chains to singular chains is a quasi-isomorphism. -/
theorem quasiIso_comparison_of_bot {a : P} (ha : ∀ x, a ≤ x) : QuasiIso (comparison R P) := by
  have hacyc := orderComplexAcyclic_of_bot R ha
  have : ContractibleSpace P := FinitePoset.contractibleSpace_of_forall_specializes a fun x ↦
    Topology.IsUpperSet.specializes_iff_le.mpr (ha x)
  rw [quasiIso_iff]
  rintro (_ | m)
  · refine quasiIsoAt_zero_of_bijective R _ ?_ fun x hx ↦ ?_
    · change Function.Bijective
        (Finsupp.mapDomain simplex : ChainSpace R P 1 → ConcreteChain R P 0)
      exact ⟨Finsupp.mapDomain_injective OrderHomology.simplex_zero_bijective.1,
        Finsupp.mapDomain_surjective OrderHomology.simplex_zero_bijective.2⟩
    · have hd : (concreteSingularChainComplex R P).d 1 0 =
          ModuleCat.ofHom (concreteBoundary R P 0) := concreteSingularChainComplex_d_succ R P 0
      have hd' : (orderChainComplex R P).d 1 0 = ModuleCat.ofHom (boundary R P 1) :=
        orderChainComplex_d R P 0
      rw [hd, ModuleCat.hom_ofHom] at hx
      rw [hd', ModuleCat.hom_ofHom]
      obtain ⟨y, hy⟩ := hx
      have haug : augmentation R _ x = 0 := by
        rw [← augmentation_compareChain_zero]
        change augmentation R _ ((comparison R P).f 0 x) = 0
        rw [← hy]
        exact augmentation_concreteBoundary_zero R y
      refine hacyc.ker_le_range 0 ?_
      rw [LinearMap.mem_ker, boundary_zero_apply, haug, zero_smul]
  · rw [quasiIsoAt_iff_exactAt _ _ (exactAt_orderChainComplex_succ R hacyc m)]
    exact exactAt_concreteSingularChainComplex R _
      (contractible_singularHomology_subsingleton R (by omega))

end DegreeZero

/-! ### The Mayer–Vietoris sequence of order complexes -/

section MayerVietoris

variable {P : Type u} [PartialOrder P] (U V : Set P)

/-- The first map of the Mayer–Vietoris sequence of order complexes, `c ↦ (c, -c)`. -/
def orderMVIn : orderChainComplex R ↥(U ∩ V) ⟶
    prodChainComplex (orderChainComplex R U) (orderChainComplex R V) :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace R (inclInterLeft U V) (n + 1)).prod
      (-mapChainSpace R (inclInterRight U V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ Prod.ext ?_ ?_)
    · change ((orderChainComplex R U).d (n + 1) n).hom _ =
        mapChainSpace R (inclInterLeft U V) (n + 1)
          (((orderChainComplex R _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
      exact boundary_mapChainSpace R (inclInterLeft U V) (n + 1) c
    · change ((orderChainComplex R V).d (n + 1) n).hom (-_) =
        -mapChainSpace R (inclInterRight U V) (n + 1)
          (((orderChainComplex R _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom,
        map_neg]
      exact congrArg Neg.neg (boundary_mapChainSpace R (inclInterRight U V) (n + 1) c)

/-- The second map of the Mayer–Vietoris sequence of order complexes, `(a, b) ↦ a + b`. -/
def orderMVOut : prodChainComplex (orderChainComplex R U) (orderChainComplex R V) ⟶
    orderChainComplex R P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace R (inclSub U) (n + 1)).coprod
      (mapChainSpace R (inclSub V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun ab ↦ ?_)
    change ((orderChainComplex R P).d (n + 1) n).hom (mapChainSpace R (inclSub U) (n + 2) ab.1 +
        mapChainSpace R (inclSub V) (n + 2) ab.2) =
      mapChainSpace R (inclSub U) (n + 1) (((orderChainComplex R U).d (n + 1) n).hom ab.1) +
        mapChainSpace R (inclSub V) (n + 1) (((orderChainComplex R V).d (n + 1) n).hom ab.2)
    rw [orderChainComplex_d, orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom,
      ModuleCat.hom_ofHom, ModuleCat.hom_ofHom, map_add,
      boundary_mapChainSpace R (inclSub U) (n + 1) ab.1,
      boundary_mapChainSpace R (inclSub V) (n + 1) ab.2]

/-- The Mayer–Vietoris short complex of order chain complexes
`0 ⟶ C(U ∩ V) ⟶ C(U) × C(V) ⟶ C(P) ⟶ 0`. -/
abbrev orderMVShortComplex : ShortComplex (ChainComplex (ModuleCat.{u} R) ℕ) where
  X₁ := orderChainComplex R ↥(U ∩ V)
  X₂ := prodChainComplex (orderChainComplex R U) (orderChainComplex R V)
  X₃ := orderChainComplex R P
  f := orderMVIn R U V
  g := orderMVOut R U V
  zero := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change mapChainSpace R (inclSub U) (n + 1) (mapChainSpace R (inclInterLeft U V) (n + 1) c) +
      mapChainSpace R (inclSub V) (n + 1) (-mapChainSpace R (inclInterRight U V) (n + 1) c) = 0
    rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
      mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]

theorem orderMV_f_apply (n : ℕ) (c : ChainSpace R ↥(U ∩ V) (n + 1)) :
    (orderMVShortComplex R U V).f.f n c =
      (mapChainSpace R (inclInterLeft U V) (n + 1) c,
        -mapChainSpace R (inclInterRight U V) (n + 1) c) := rfl

theorem orderMV_g_apply (n : ℕ) (a : ChainSpace R U (n + 1)) (b : ChainSpace R V (n + 1)) :
    (orderMVShortComplex R U V).g.f n (a, b) =
      mapChainSpace R (inclSub U) (n + 1) a + mapChainSpace R (inclSub V) (n + 1) b := rfl

/-- Every chain-module vector of `P` splits as a sum of one supported in `U` and one supported in
`V` when every chain lies in `U` or in `V`. -/
theorem exists_split
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))
    {k : ℕ} (z : ChainSpace R P k) :
    ∃ a b, mapChainSpace R (inclSub U) k a + mapChainSpace R (inclSub V) k b = z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨0, 0, by simp only [map_zero, add_zero]⟩
  | add z z' hz hz' =>
    obtain ⟨a, b, rfl⟩ := hz
    obtain ⟨a', b', rfl⟩ := hz'
    exact ⟨a + a', b + b', by rw [map_add, map_add]; abel⟩
  | single s r =>
    rcases hcov k s with h | h
    · refine ⟨Finsupp.single (s.restrict U h) r, 0, ?_⟩
      rw [map_zero, add_zero, mapChainSpace_single, Chain.map_restrict]
    · refine ⟨0, Finsupp.single (s.restrict V h) r, ?_⟩
      rw [map_zero, zero_add, mapChainSpace_single, Chain.map_restrict]

/-- If a vector supported in `U` is also supported in `V`, it comes from `U ∩ V`. -/
theorem exists_inter_of_eq {k : ℕ} {a : ChainSpace R U k} {b : ChainSpace R V k}
    (h : mapChainSpace R (inclSub U) k a = mapChainSpace R (inclSub V) k b) :
    ∃ c, mapChainSpace R (inclInterLeft U V) k c = a ∧
      mapChainSpace R (inclInterRight U V) k c = b := by
  classical
  have hz : mapChainSpace R (inclSub U) k a ∈
      LinearMap.range (mapChainSpace R (inclSub (U ∩ V)) k) := by
    rw [mem_range_mapChainSpace_inclSub]
    intro s hs x hx
    refine ⟨mem_range_mapChainSpace_inclSub R |>.mp ⟨a, rfl⟩ s hs x hx, ?_⟩
    rw [h] at hs
    exact mem_range_mapChainSpace_inclSub R |>.mp ⟨b, rfl⟩ s hs x hx
  obtain ⟨c, hc⟩ := hz
  refine ⟨c, mapChainSpace_injective R (inclSub U) k ?_, mapChainSpace_injective R (inclSub V) k ?_⟩
  · rw [← hc, ← LinearMap.comp_apply, mapChainSpace_comp, inclInterLeft_trans]
  · rw [← h, ← hc, ← LinearMap.comp_apply, mapChainSpace_comp, inclInterRight_trans]

/-- The Mayer–Vietoris sequence of order complexes is short exact when every chain lies in `U` or
in `V`. -/
theorem orderMVShortExact
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V)) :
    (orderMVShortComplex R U V).ShortExact := by
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  apply ModuleCat.shortComplex_shortExact
  · rintro ⟨a, b⟩
    change (orderMVShortComplex R U V).g.f n (a, b) = 0 ↔
      (a, b) ∈ Set.range ((orderMVShortComplex R U V).f.f n)
    rw [orderMV_g_apply]
    constructor
    · intro hab
      have h : mapChainSpace R (inclSub U) (n + 1) a =
          mapChainSpace R (inclSub V) (n + 1) (-b) := by
        rw [map_neg]
        exact eq_neg_of_add_eq_zero_left hab
      obtain ⟨c, hc₁, hc₂⟩ := exists_inter_of_eq R U V h
      refine ⟨c, ?_⟩
      rw [orderMV_f_apply, hc₁, hc₂, neg_neg]
    · rintro ⟨c, hc⟩
      have hc' : (mapChainSpace R (inclInterLeft U V) (n + 1) c,
          -mapChainSpace R (inclInterRight U V) (n + 1) c) = (a, b) := hc
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hc'
      rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
        mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]
  · intro c c' h
    have h1 := congrArg Prod.fst h
    change ((orderMVShortComplex R U V).f.f n c).1 =
      ((orderMVShortComplex R U V).f.f n c').1 at h1
    rw [orderMV_f_apply, orderMV_f_apply] at h1
    exact mapChainSpace_injective R _ _ h1
  · intro z
    obtain ⟨a, b, h⟩ := exists_split R U V hcov z
    exact ⟨(a, b), h⟩

end MayerVietoris

/-! ### Comparing the two Mayer–Vietoris sequences -/

section Compare

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
variable (U V : Set P)
variable (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))

/-- In degree `n`, the comparison into `{U, V}`-small singular chains. -/
def smallCompareChain (n : ℕ) : ChainSpace R P (n + 1) →ₗ[R] SmallChain R U V n :=
  Finsupp.lmapDomain R R fun s ↦ ⟨simplex s, isSmallSimplex_simplex U V hcov s⟩

theorem smallChainIncl_comp_smallCompareChain (n : ℕ) :
    smallChainIncl R U V n ∘ₗ smallCompareChain R U V hcov n = compareChain R P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp only [smallChainIncl, smallCompareChain, LinearMap.coe_comp, Function.comp_apply,
      Finsupp.lsingle_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      compareChain_single]

/-- The comparison chain map into `{U, V}`-small singular chains. -/
def smallComparison : orderChainComplex R P ⟶ smallSingularChainComplex R U V :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (smallCompareChain R U V hcov n)) fun n ↦ by
    rw [orderChainComplex_d, smallSingularChainComplex_d_succ]
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ smallChainIncl_injective R U V n ?_)
    change smallChainIncl R U V n
        (smallBoundary R U V n (smallCompareChain R U V hcov (n + 1) c)) =
      smallChainIncl R U V n (smallCompareChain R U V hcov n (boundary R P (n + 1) c))
    rw [← LinearMap.comp_apply (smallChainIncl R U V n), smallChainIncl_comp_smallBoundary,
      LinearMap.comp_apply, ← LinearMap.comp_apply (smallChainIncl R U V (n + 1)),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply (smallChainIncl R U V n),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply,
      concreteBoundary_comp_compareChain, LinearMap.comp_apply]

theorem smallComparison_comp_inclusion :
    smallComparison R U V hcov ≫ smallChainInclusion R U V = comparison R P :=
  HomologicalComplex.hom_ext _ _ fun n ↦
    ModuleCat.hom_ext (smallChainIncl_comp_smallCompareChain R U V hcov n)

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_f_apply (n : ℕ) (c : ConcreteChain R ↥(U ∩ V) n) :
    (mayerVietorisShortComplex R U V).f.f n c =
      (concreteMapChain R (mvInclUVToU U V) n c, -concreteMapChain R (mvInclUVToV U V) n c) := by
  apply Prod.ext
  · change concreteMapChain R (mvInclUVToU U V) n c - 0 = _
    rw [sub_zero]
  · change 0 - concreteMapChain R (mvInclUVToV U V) n c = _
    rw [zero_sub]

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_g_apply (n : ℕ) (a : ConcreteChain R U n) (b : ConcreteChain R V n) :
    (mayerVietorisShortComplex R U V).g.f n (a, b) =
      smallMapFromU R U V n a + smallMapFromV R U V n b := rfl

/-- The comparison maps the Mayer–Vietoris sequence of order complexes to the singular one. -/
def mvComparison : orderMVShortComplex R U V ⟶ mayerVietorisShortComplex R U V where
  τ₁ := comparison R ↥(U ∩ V)
  τ₂ := McCord.prodChainMap (comparison R U) (comparison R V)
  τ₃ := smallComparison R U V hcov
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change (mayerVietorisShortComplex R U V).f.f n (compareChain R _ n c) =
      (McCord.prodChainMap (comparison R U) (comparison R V)).f n
        ((orderMVShortComplex R U V).f.f n c)
    rw [orderMV_f_apply, singularMV_f_apply]
    refine Prod.ext ?_ ?_
    · exact congr($(compareChain_naturality R (inclInterLeft U V)
        (continuous_orderEmbedding _) n) c).symm
    · change -_ = compareChain R V n (-_)
      rw [map_neg]
      exact congr(-$(compareChain_naturality R (inclInterRight U V)
        (continuous_orderEmbedding _) n) c).symm
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext ?_)
    rintro ⟨a, b⟩
    change (mayerVietorisShortComplex R U V).g.f n (compareChain R U n a, compareChain R V n b) =
      smallCompareChain R U V hcov n ((orderMVShortComplex R U V).g.f n (a, b))
    rw [orderMV_g_apply, singularMV_g_apply, map_add]
    symm
    congr 1
    · change (smallCompareChain R U V hcov n ∘ₗ mapChainSpace R (inclSub U) (n + 1)) a =
        (smallMapFromU R U V n ∘ₗ compareChain R U n) a
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromU, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub U) continuous_subtypeVal s).symm
    · change (smallCompareChain R U V hcov n ∘ₗ mapChainSpace R (inclSub V) (n + 1)) b =
        (smallMapFromV R U V n ∘ₗ compareChain R V n) b
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromV, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub V) continuous_subtypeVal s).symm

include hcov in
/-- **Gluing.** If every chain lies in one of two open sets `U` and `V`, and the comparison is a
quasi-isomorphism for `U`, `V` and `U ∩ V`, then it is one for the whole space. -/
theorem quasiIso_comparison_of_cover (hU : IsOpen U) (hV : IsOpen V)
    (hu : QuasiIso (comparison R U)) (hv : QuasiIso (comparison R V))
    (huv : QuasiIso (comparison R ↥(U ∩ V))) : QuasiIso (comparison R P) := by
  have hUV : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases hcov 1 ⟨{x}, by simp, by simp⟩ with h | h
    · exact Or.inl (h x (Finset.mem_singleton_self x))
    · exact Or.inr (h x (Finset.mem_singleton_self x))
  have h3 : QuasiIso (smallComparison R U V hcov) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃ (mvComparison R U V hcov)
      (orderMVShortExact R U V hcov) (mayerVietorisShortExact R U V) huv
      (McCord.prodChainMap_quasiIso _ _)
  have hincl : QuasiIso (smallChainInclusion R U V) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology R hU hV hUV n)
  rw [← smallComparison_comp_inclusion R U V hcov]
  infer_instance

end Compare

/-! ### Transport, the empty case and induction over upper sets -/

section Induction

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The comparison is a quasi-isomorphism for `P` if it is one for an order-isomorphic `Q`. -/
theorem quasiIso_comparison_of_orderIso {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (e : P ≃o Q) (h : QuasiIso (comparison R Q)) :
    QuasiIso (comparison R P) := by
  have hc : Continuous e.toOrderEmbedding := continuous_orderEmbedding _
  have hc' : Continuous e.symm.toOrderEmbedding := continuous_orderEmbedding _
  let he : P ≃ₜ Q := { e.toEquiv with continuous_toFun := hc, continuous_invFun := hc' }
  have hq : QuasiIso (concreteSingularChainMap R ⟨e.toOrderEmbedding, hc⟩) :=
    McCord.quasiIso_concreteSingularChainMap_of_homotopyEquiv R he.toHomotopyEquiv
  have := isIso_orderChainMap_of_orderIso R e
  have : QuasiIso (comparison R P ≫ concreteSingularChainMap R ⟨e.toOrderEmbedding, hc⟩) := by
    rw [comparison_naturality R e.toOrderEmbedding hc]
    infer_instance
  exact quasiIso_of_comp_right (comparison R P) (concreteSingularChainMap R ⟨_, hc⟩)

/-- The comparison is a quasi-isomorphism for the empty partial order. -/
theorem quasiIso_comparison_of_isEmpty [IsEmpty P] : QuasiIso (comparison R P) := by
  rw [quasiIso_iff]
  intro n
  have h1 : Subsingleton ((orderChainComplex R P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)⟩
  have h2 : Subsingleton ((concreteSingularChainComplex R P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun σ ↦ isEmptyElim (σ default)⟩
  rw [quasiIsoAt_iff_exactAt _ _ (exactAt_of_subsingleton R n h1)]
  exact exactAt_of_subsingleton R n h2

variable [Finite P]

/-- The comparison is a quasi-isomorphism on every upper set. -/
theorem quasiIso_comparison_upperSet (W : Set P) (hW : IsUpperSet W) :
    QuasiIso (comparison R W) := by
  classical
  induction W using (measure (Set.ncard : Set P → ℕ)).wf.induction with
  | h W ih =>
    by_cases hw : W.Nonempty
    · obtain ⟨a, ha⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ W) hw
      by_cases h_eq : W = Ici a
      · subst h_eq
        exact quasiIso_comparison_of_bot R (a := ⟨a, le_rfl⟩) fun x ↦ x.property
      let B : Set P := W \ {a}
      have hB : IsUpperSet B := by
        intro x y hxy hx
        refine ⟨hW hxy hx.1, fun hy ↦ hx.2 ?_⟩
        have hy' : y = a := hy
        have hxa : x ≤ a := hy' ▸ hxy
        exact le_antisymm hxa (ha.2 hx.1 hxa)
      have hBW : B ⊆ W := sdiff_subset
      have hABW : Ici a ∩ B ⊆ W := inter_subset_right.trans hBW
      have hltB : B ⊂ W := ⟨hBW, fun h ↦ (h ha.1).2 rfl⟩
      have hltAB : Ici a ∩ B ⊂ W := (inter_subset_right : Ici a ∩ B ⊆ B).trans_ssubset hltB
      let A' : Set W := Subtype.val ⁻¹' Ici a
      let B' : Set W := Subtype.val ⁻¹' B
      have hA' : IsOpen A' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        ((IsUpperSet.Ici a).preimage (Subtype.mono_coe _))
      have hB' : IsOpen B' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        (hB.preimage (Subtype.mono_coe _))
      refine quasiIso_comparison_of_cover R A' B' (fun k s ↦ ?_) hA' hB' ?_ ?_ ?_
      · by_cases has : (⟨a, ha.1⟩ : W) ∈ s.carrier
        · left
          intro x hx
          rcases s.isChain.total has hx with h | h
          · exact h
          · change a ≤ x.val
            exact le_of_eq (le_antisymm (show x.val ≤ a from h) (ha.2 x.property h)).symm
        · right
          intro x hx
          refine ⟨x.property, fun hxa ↦ has ?_⟩
          have : x = ⟨a, ha.1⟩ := Subtype.ext hxa
          rwa [← this]
      · exact quasiIso_comparison_of_bot R (a := ⟨⟨a, ha.1⟩, le_rfl⟩) fun x ↦ x.property
      · exact quasiIso_comparison_of_orderIso R (subtypeWithin (A := B) hBW)
          (ih B (ncard_lt_ncard hltB) hB)
      · exact quasiIso_comparison_of_orderIso R (subtypeWithin (A := Ici a ∩ B) hABW)
          (ih (Ici a ∩ B) (ncard_lt_ncard hltAB) ((IsUpperSet.Ici a).inter hB))
    · have he : W = ∅ := not_nonempty_iff_eq_empty.mp hw
      subst he
      exact quasiIso_comparison_of_isEmpty R

variable (P) in
/-- **The order complex computes singular homology with coefficients in any commutative ring.**
For a finite partial order with the upper-set topology, the comparison chain map from order
chains to singular chains with coefficients in `R` is a quasi-isomorphism. -/
theorem quasiIso_comparison : QuasiIso (comparison R P) :=
  quasiIso_comparison_of_orderIso R OrderIso.Set.univ.symm
    (quasiIso_comparison_upperSet R univ isUpperSet_univ)

variable (P) in
/-- The homology of the order complex of a finite partial order with coefficients in `R` is the
singular homology of its upper-set topology with coefficients in `R`. -/
def homologyIsoSingularHomology (n : ℕ) :
    (orderChainComplex R P).homology n ≅ SingularHomology R P n :=
  have := quasiIso_comparison R P
  isoOfQuasiIsoAt (comparison R P) n ≪≫ (singularHomologyIsoConcrete R P n).symm

variable (P) in
/-- The integral homology of the order complex of a finite partial order is the integral singular
homology of its upper-set topology. -/
def intHomologyIsoSingularHomology (n : ℕ) :
    (orderChainComplex ℤ P).homology n ≅ SingularHomology ℤ P n :=
  homologyIsoSingularHomology ℤ P n

variable (P) in
/-- The rational statement `TopologyByExample.OrderHomology.quasiIso_comparison`, recovered as a
special case. -/
theorem quasiIso_comparison_rat : QuasiIso (OrderHomology.comparison P) :=
  quasiIso_comparison ℚ P

end Induction

end TopologyByExample.OrderHomologyR

end

end _Consolidated_008
