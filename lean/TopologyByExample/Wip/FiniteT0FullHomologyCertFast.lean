/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertBasic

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
