/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.WitnessCode
public import TopologyByExample.Slices.FiniteT0.HomologyBridge
public import TopologyByExample.Wip.FiniteT0FullCodeComponents

/-!
# Witnesses for the full 32-coordinate finite T₀ rows

This is the 32-coordinate twin of `Slices.FiniteT0.WitnessCode`. A row of the 32 values of
`TopologyByExample.FinitePoset.Property` (in the order of its constructors, `coordinate`) is
*realised* when some finite T₀ space has exactly these values (`realisedRows`). A row is encoded
by a natural number below `2 ^ 32` whose bit `i` is the value of coordinate `i` (`wordRow32`).
Bits `0`–`21` are those of the 23-coordinate words; the Euler characteristic, bit `22` of a
23-coordinate word, is bit `31` here, and bits `22`–`30` are the nine homotopy coordinates.

## The homotopy coordinates of a code

The nine homotopy coordinates (simply connected, aspherical, abelian / finite / torsion-free
fundamental group, acyclic, rationally acyclic, torsion-free homology, trivial first homology)
are certified through a partition of the points of a code into clopen pieces (`Piece`). Each piece
carries

* a bit mask of its points, checked nonempty and clopen (closed upwards and downwards);
* a dismantling of the piece onto a subset `core` (beat-point removals, a homotopy equivalence);
* a code `code` matched with the core by an order isomorphism (`Code.embedCheck`), so that the
  piece is homotopy equivalent to the space of `code`;
* a `ComponentHomotopyData` for `code`: the nine values with proofs.

The values of the whole space follow (`Piece.combine`, `Code.agrees_of_piecesOK`): six of the
coordinates hold exactly when they hold on every piece, and simple connectivity, acyclicity and
rational acyclicity hold exactly when there is a single piece and they hold on it.

`Code.realisesWord32_of` then combines the cheap tests of `Slices.FiniteT0.Decide`, five map
coordinates, the computed Euler number and these homotopy values into the realisation of a word.
`Code.realisesWord32_of_realisesWord` instead reuses a 23-coordinate certificate. The Lefschetz
theorem gives the fixed-point property of rationally acyclic spaces
(`Code.fixedPointProperty_of_agrees`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

namespace TopologyByExample.FinitePoset

open Set Topology

/-! ### Rows and words -/

/-- The 32 coordinates, in the order of the constructors of `Property`. -/
def coordinate : Fin 32 → Property :=
  ![.discrete, .indiscrete, .empty, .sizeOne, .almostDiscrete, .uniquelyHomogeneous, .rigid,
    .abelianHomeomorphismGroup, .normal, .completelyNormal, .semiregular,
    .extremallyDisconnected, .dimAtMostOne, .connected, .hereditarilyConnected, .hyperconnected,
    .ultraconnected, .biconnected, .hasDispersionPoint, .fixedPointProperty,
    .homeomorphismFixedPointProperty, .hSpace, .simplyConnected, .aspherical,
    .abelianFundamentalGroup, .finiteFundamentalGroup, .torsionFreeFundamentalGroup, .acyclic,
    .rationallyAcyclic, .torsionFreeHomology, .trivialFirstHomology, .eulerCharacteristicZero]

/-- The rows of the 32 values realised by finite T₀ spaces. -/
def realisedRows : Set (Slices.Row 32) :=
  {r | ∃ (X : Type) (_ : TopologicalSpace X), Finite X ∧ T0Space X ∧
    ∀ i, (coordinate i).holds X ↔ r i = true}

/-- The row encoded by `w`: coordinate `i` has the value of bit `i`. -/
def wordRow32 (w : ℕ) : Slices.Row 32 := fun i ↦ w.testBit i

/-- Every word of the list encodes a realised row. -/
def AllRealised32 (l : List ℕ) : Prop := ∀ w ∈ l, wordRow32 w ∈ realisedRows

theorem AllRealised32.nil : AllRealised32 [] := by simp [AllRealised32]

theorem AllRealised32.cons {w : ℕ} {l : List ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hl : AllRealised32 l) : AllRealised32 (w :: l) :=
  List.forall_mem_cons.mpr ⟨hw, hl⟩

theorem AllRealised32.append {l l' : List ℕ} (hl : AllRealised32 l) (hl' : AllRealised32 l') :
    AllRealised32 (l ++ l') :=
  List.forall_mem_append.mpr ⟨hl, hl'⟩

/-- **Lower bound.** A duplicate-free list of realised words below `2 ^ 32` gives as many
realised rows. -/
theorem le_ncard_of_allRealised32 {l : List ℕ} (hl : AllRealised32 l) (hnd : l.Nodup)
    (hlt : ∀ w ∈ l, w < 2 ^ 32) : l.length ≤ realisedRows.ncard := by
  have hmem (i : Fin l.length) : l.getD i 0 ∈ l := by
    rw [List.getD_eq_getElem _ _ i.isLt]
    exact List.getElem_mem _
  refine Slices.Sparse.le_ncard_of_witnesses _ (fun i ↦ wordRow32 (l.getD i 0))
    (Slices.Sparse.bitRows_injective (fun i : Fin l.length ↦ l.getD i 0)
      (fun i ↦ hlt _ (hmem i)) fun i j hij ↦ ?_) fun i ↦ hl _ (hmem i)
  simp only [List.getD_eq_getElem _ _ i.isLt, List.getD_eq_getElem _ _ j.isLt] at hij
  exact Fin.ext ((List.Nodup.getElem_inj_iff hnd).mp hij)

/-! ### The nine homotopy coordinates -/

/-- Truth values for the nine homotopy coordinates. -/
structure HomotopyValues where
  /-- Simply connected. -/
  simplyConnected : Bool
  /-- Aspherical. -/
  aspherical : Bool
  /-- Abelian fundamental groups. -/
  abelianFundamentalGroup : Bool
  /-- Finite fundamental groups. -/
  finiteFundamentalGroup : Bool
  /-- Torsion-free fundamental groups. -/
  torsionFreeFundamentalGroup : Bool
  /-- Acyclic. -/
  acyclic : Bool
  /-- Rationally acyclic. -/
  rationallyAcyclic : Bool
  /-- Torsion-free integral homology. -/
  torsionFreeHomology : Bool
  /-- Trivial first integral homology. -/
  trivialFirstHomology : Bool

/-- The values agree with the nine homotopy coordinates of `Y`. -/
structure HomotopyValues.Agrees (v : HomotopyValues) (Y : Type*) [TopologicalSpace Y] :
    Prop where
  simplyConnected : SimplyConnectedSpace Y ↔ v.simplyConnected = true
  aspherical : AsphericalSpace Y ↔ v.aspherical = true
  abelianFundamentalGroup : AbelianFundamentalGroupSpace Y ↔ v.abelianFundamentalGroup = true
  finiteFundamentalGroup : FiniteFundamentalGroupSpace Y ↔ v.finiteFundamentalGroup = true
  torsionFreeFundamentalGroup :
    TorsionFreeFundamentalGroupSpace Y ↔ v.torsionFreeFundamentalGroup = true
  acyclic : AcyclicSpace Y ↔ v.acyclic = true
  rationallyAcyclic : RationallyAcyclicSpace Y ↔ v.rationallyAcyclic = true
  torsionFreeHomology : TorsionFreeHomologySpace Y ↔ v.torsionFreeHomology = true
  trivialFirstHomology : TrivialFirstHomologySpace Y ↔ v.trivialFirstHomology = true

/-- **Transfer along a homotopy equivalence.** All nine homotopy coordinates are homotopy
invariants. -/
theorem HomotopyValues.Agrees.of_homotopyEquiv {v : HomotopyValues} {Y Z : Type u}
    [TopologicalSpace Y] [TopologicalSpace Z] (h : v.Agrees Z)
    (e : ContinuousMap.HomotopyEquiv Y Z) : v.Agrees Y where
  simplyConnected := e.simplyConnectedSpace_iff.trans h.simplyConnected
  aspherical := (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).trans h.aspherical
  abelianFundamentalGroup :=
    (CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).trans
      h.abelianFundamentalGroup
  finiteFundamentalGroup :=
    (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).trans h.finiteFundamentalGroup
  torsionFreeFundamentalGroup :=
    (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans
      h.torsionFreeFundamentalGroup
  acyclic := (CWComplexes.acyclicSpace_iff_of_homotopyEquiv e).trans h.acyclic
  rationallyAcyclic :=
    (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).trans h.rationallyAcyclic
  torsionFreeHomology :=
    (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).trans h.torsionFreeHomology
  trivialFirstHomology :=
    (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e).trans h.trivialFirstHomology

/-- Transfer along a homeomorphism. -/
theorem HomotopyValues.Agrees.of_homeomorph {v : HomotopyValues} {Y Z : Type u}
    [TopologicalSpace Y] [TopologicalSpace Z] (h : v.Agrees Z) (e : Y ≃ₜ Z) : v.Agrees Y :=
  h.of_homotopyEquiv e.toHomotopyEquiv

/-- The values of a contractible space: every coordinate holds. -/
def HomotopyValues.contractible : HomotopyValues :=
  ⟨true, true, true, true, true, true, true, true, true⟩

theorem HomotopyValues.agrees_contractible (Y : Type*) [TopologicalSpace Y]
    [ContractibleSpace Y] : HomotopyValues.contractible.Agrees Y := by
  have hac : AcyclicSpace Y := CWComplexes.contractible_acyclic
  exact
    { simplyConnected := iff_of_true inferInstance rfl
      aspherical := iff_of_true CWComplexes.contractible_aspherical rfl
      abelianFundamentalGroup :=
        iff_of_true CWComplexes.simplyConnected_abelianFundamentalGroup rfl
      finiteFundamentalGroup := iff_of_true CWComplexes.simplyConnected_finiteFundamentalGroup rfl
      torsionFreeFundamentalGroup :=
        iff_of_true CWComplexes.simplyConnected_torsionFreeFundamentalGroup rfl
      acyclic := iff_of_true hac rfl
      rationallyAcyclic := iff_of_true CWComplexes.contractible_rationallyAcyclic rfl
      torsionFreeHomology := iff_of_true CWComplexes.acyclic_torsionFreeHomology rfl
      trivialFirstHomology := iff_of_true CWComplexes.acyclic_trivialFirstHomology rfl }

/-- Whether the nine values agree with bits `22`–`30` of the word `w`. -/
def HomotopyValues.matchesWord (v : HomotopyValues) (w : ℕ) : Bool :=
  v.simplyConnected == bit w 22 && v.aspherical == bit w 23 &&
    v.abelianFundamentalGroup == bit w 24 && v.finiteFundamentalGroup == bit w 25 &&
    v.torsionFreeFundamentalGroup == bit w 26 && v.acyclic == bit w 27 &&
    v.rationallyAcyclic == bit w 28 && v.torsionFreeHomology == bit w 29 &&
    v.trivialFirstHomology == bit w 30

/-- **Homotopy data of a component.** The nine homotopy values of the space of a code, with
proofs. Later certificates (homology computations, presentations of the fundamental group,
asphericity results) produce values of this type. -/
structure ComponentHomotopyData (k : Code) where
  /-- The nine values. -/
  values : HomotopyValues
  /-- They are the values of the space of `k`. -/
  agrees : values.Agrees k.Space

/-- The homotopy data of a code whose space is contractible. -/
def ComponentHomotopyData.ofContractible (k : Code) [ContractibleSpace k.Space] :
    ComponentHomotopyData k :=
  ⟨.contractible, HomotopyValues.agrees_contractible _⟩

/-- The one-point code. -/
def pointCode : Code := ⟨[1], by decide +kernel⟩

instance : Subsingleton pointCode.Space :=
  ⟨fun x y ↦ Code.Space.ext (by have := x.lt; have := y.lt; simp_all [pointCode, Code.n])⟩

instance : Nonempty pointCode.Space := ⟨⟨0, by decide⟩⟩

instance : ContractibleSpace pointCode.Space := CWComplexes.nonempty_subsingleton_contractible

/-- The homotopy data of the one-point code. -/
def pointData : ComponentHomotopyData pointCode := .ofContractible pointCode

/-! ### Pieces -/

/-- An order isomorphism between spaces with the topology of upper sets is a homeomorphism. -/
def homeomorphOfOrderEquiv {α β : Type*} [Preorder α] [Preorder β] [TopologicalSpace α]
    [Topology.IsUpperSet α] [TopologicalSpace β] [Topology.IsUpperSet β] (e : α ≃ β)
    (he : ∀ a b, e a ≤ e b ↔ a ≤ b) : α ≃ₜ β where
  toEquiv := e
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun a b h ↦ (he a b).mpr h
  continuous_invFun := (Topology.IsUpperSet.monotone_iff_continuous (f := e.symm)).mp
    fun a b h ↦ by
      rw [← he, e.apply_symm_apply, e.apply_symm_apply]
      exact h

/-- A finite set as a subspace, seen through the set it coerces to. -/
def finsetCoeHomeomorph {α : Type*} [TopologicalSpace α] (s : Finset α) :
    (↑s : Set α) ≃ₜ s where
  toFun x := ⟨x.val, x.property⟩
  invFun x := ⟨x.val, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal.subtype_mk _
  continuous_invFun := continuous_subtypeVal.subtype_mk _

/-- A clopen piece of the points of a code, certified homotopy equivalent to the space of the
code `code` through a dismantling onto `core` and an embedding of `code` onto `core`. -/
structure Piece where
  /-- The labels of the points of the piece. -/
  mask : ℕ
  /-- Beat-point removals dismantling the piece onto the core. -/
  steps : List (ℕ × ℕ)
  /-- The labels of the points of the core. -/
  core : ℕ
  /-- A code isomorphic to the core. -/
  code : Code
  /-- The point `i` of `code` is the point `emb[i]` of the core. -/
  emb : List ℕ
  /-- The homotopy coordinates of `code`. -/
  data : ComponentHomotopyData code

namespace Piece

/-- The values of a piece. -/
abbrev values (p : Piece) : HomotopyValues := p.data.values

/-- A value of the unique piece, and `false` unless there is exactly one piece. -/
def single (f : HomotopyValues → Bool) : List Piece → Bool
  | [p] => f p.values
  | _ => false

/-- Whether a value holds on every piece. -/
def every (f : HomotopyValues → Bool) (ps : List Piece) : Bool :=
  ps.all fun p ↦ f p.values

/-- The values of a space partitioned into the given pieces. -/
def combine (ps : List Piece) : HomotopyValues where
  simplyConnected := single (·.simplyConnected) ps
  aspherical := every (·.aspherical) ps
  abelianFundamentalGroup := every (·.abelianFundamentalGroup) ps
  finiteFundamentalGroup := every (·.finiteFundamentalGroup) ps
  torsionFreeFundamentalGroup := every (·.torsionFreeFundamentalGroup) ps
  acyclic := single (·.acyclic) ps
  rationallyAcyclic := single (·.rationallyAcyclic) ps
  torsionFreeHomology := every (·.torsionFreeHomology) ps
  trivialFirstHomology := every (·.trivialFirstHomology) ps

theorem every_eq_true {f : HomotopyValues → Bool} {ps : List Piece} :
    every f ps = true ↔ ∀ i : Fin ps.length, f ps[i].values = true := by
  rw [every, List.all_eq_true]
  constructor
  · exact fun h i ↦ h _ (List.getElem_mem _)
  · intro h p hp
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hp
    exact h ⟨i, hi⟩

end Piece

namespace Code

variable (c : Code)

/-- Whether the mask `m` is closed upwards and downwards, the masks `ups` being the up masks. -/
def clopenMask (ups : List ℕ) (m : ℕ) : Bool :=
  allIdx (fun x r ↦ !bit m x || (subMask r m && subMask (ups.getD x 0) m)) c.rows 0

/-- Whether the masks are pairwise disjoint and cover the points of `c`. -/
def partitionCheck (masks : List ℕ) : Bool :=
  Nat.beq (orIdx (fun _ m ↦ m) masks 0) (2 ^ c.n - 1) &&
    allIdx (fun i a ↦ allIdx (fun j b ↦ Nat.beq i j || Nat.beq (Nat.land a b) 0) masks 0)
      masks 0

/-- Whether the piece is nonempty and clopen, dismantles onto its core, and its code matches the
core. -/
def pieceCheck (ups : List ℕ) (p : Piece) : Bool :=
  !Nat.beq p.mask 0 && c.clopenMask ups p.mask && c.checkDismantle ups p.mask p.steps p.core &&
    c.embedCheck p.code p.emb p.core

/-- Whether the pieces form a certified partition of the points of `c`. -/
def piecesOK (ups : List ℕ) (ps : List Piece) : Bool :=
  c.upsOK ups && c.partitionCheck (ps.map Piece.mask) && ps.all (c.pieceCheck ups)

variable {c}

theorem isClopen_of_clopenMask {ups : List ℕ} (hups : c.upsOK ups = true) {m : ℕ}
    (h : c.clopenMask ups m = true) : IsClopen (↑(c.maskSet m) : Set c.Space) := by
  have hx := (allIdx_points (P := fun x : c.Space ↦ m.testBit x.val = true →
      (∀ j, (c.row x.val).testBit j = true → m.testBit j = true) ∧
      ∀ j, (ups.getD x.val 0).testBit j = true → m.testBit j = true) fun x ↦ by
    simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
      Bool.and_eq_true, subMask_eq_true]
    cases m.testBit x.val <;> simp).mp h
  constructor
  · rw [← isOpen_compl_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro a b hab hb ha
    apply hb
    simp only [Finset.mem_coe, mem_maskSet] at ha ⊢
    exact (hx b ha).1 a.val hab
  · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro a b hab ha
    simp only [Finset.mem_coe, mem_maskSet] at ha ⊢
    exact (hx a ha).2 b.val ((testBit_getD_of_upsOK hups a).mpr ⟨b.lt, hab⟩)

/-- The facts a checked partition provides. -/
theorem partition_of_partitionCheck {masks : List ℕ} (h : c.partitionCheck masks = true) :
    (∀ x : c.Space, ∃ i, ∃ hi : i < masks.length, masks[i].testBit x.val = true) ∧
    (∀ i (hi : i < masks.length) j, masks[i].testBit j = true → j < c.n) ∧
    ∀ i j (hi : i < masks.length) (hj : j < masks.length), i ≠ j → ∀ k,
      masks[i].testBit k = true → masks[j].testBit k = false := by
  simp only [partitionCheck, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨hor, hdis⟩ := h
  have hbit (j : ℕ) : (∃ i, ∃ hi : i < masks.length, masks[i].testBit j = true) ↔ j < c.n := by
    have := testBit_orIdx (f := fun _ m ↦ m) (l := masks) (k := 0) (j := j)
    rw [hor, Nat.testBit_two_pow_sub_one, decide_eq_true_eq] at this
    exact this.symm
  refine ⟨fun x ↦ (hbit x.val).mpr x.lt, fun i hi j hj ↦ (hbit j).mp ⟨i, hi, hj⟩,
    fun i j hi hj hij k hk ↦ ?_⟩
  · have := allIdx_eq_true.mp (allIdx_eq_true.mp hdis i hi) j hj
    simp only [Nat.zero_add, Bool.or_eq_true, Nat.beq_eq] at this
    rcases this with h | h
    · exact absurd h hij
    · have := congrArg (fun m ↦ m.testBit k) h
      change (masks[i] &&& masks[j]).testBit k = (0 : ℕ).testBit k at this
      rw [Nat.testBit_land, hk, Nat.zero_testBit, Bool.true_and] at this
      exact this

/-- A checked piece is homotopy equivalent to the space of its code. -/
theorem nonempty_homotopyEquiv_of_pieceCheck {ups : List ℕ} (hups : c.upsOK ups = true)
    {p : Piece} (hd : c.checkDismantle ups p.mask p.steps p.core = true)
    (he : c.embedCheck p.code p.emb p.core = true) :
    Nonempty (ContinuousMap.HomotopyEquiv (↑(c.maskSet p.mask) : Set c.Space) p.code.Space) := by
  have hdis := dismantles_of_checkDismantle hups p.steps p.mask p.core hd
  obtain ⟨e, he⟩ := exists_equiv_of_embedCheck he
  exact ⟨(finsetCoeHomeomorph _).toHomotopyEquiv.trans
    (hdis.homotopyEquiv.trans (homeomorphOfOrderEquiv e he).symm.toHomotopyEquiv)⟩

private theorem global_iff {X : Type*} [TopologicalSpace X] {ps : List Piece}
    (U : Fin ps.length → Set X) (hU : ∀ i, IsClopen (U i)) (hne : ∀ i, (U i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) (hcov : ∀ x, ∃ i, x ∈ U i)
    {PX : Prop} {PU : Set X → Prop} (f : HomotopyValues → Bool)
    (hiff : ∀ {V : Set X}, IsClopen V → V.Nonempty → (PX ↔ V = univ ∧ PU V))
    (hconn : PX → PreconnectedSpace X) (hnon : PX → Nonempty X)
    (hfield : ∀ i, PU (U i) ↔ f ps[i].values = true) :
    PX ↔ Piece.single f ps = true := by
  match ps, U, hU, hne, hd, hcov, hfield with
  | [], U, _, _, _, hcov, _ =>
    simp only [Piece.single, Bool.false_eq_true, iff_false]
    intro h
    obtain ⟨x⟩ := hnon h
    exact (hcov x).choose.elim0
  | [p], U, hU, hne, _, hcov, hfield =>
    let i₀ : Fin [p].length := ⟨0, by simp⟩
    have huniv : U i₀ = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨i, hi⟩ := hcov x
      have : i = i₀ := Fin.ext (by
        have := i.isLt
        simp only [List.length_singleton, Nat.lt_one_iff] at this
        exact this)
      rwa [this] at hi
    rw [hiff (hU i₀) (hne i₀)]
    exact ⟨fun h ↦ (hfield i₀).mp h.2, fun h ↦ ⟨huniv, (hfield i₀).mpr h⟩⟩
  | p :: q :: l, U, hU, hne, hd, _, _ =>
    simp only [Piece.single, Bool.false_eq_true, iff_false]
    intro h
    have := hconn h
    exact FiniteT0.not_preconnectedSpace_of_isClopen (hU ⟨0, by simp⟩) (hne ⟨0, by simp⟩)
      (hne ⟨1, by simp⟩) (hd (Fin.ne_of_val_ne zero_ne_one)) this

/-- **The homotopy values of a partitioned code.** -/
theorem agrees_of_piecesOK {ups : List ℕ} {ps : List Piece} (h : c.piecesOK ups ps = true) :
    (Piece.combine ps).Agrees c.Space := by
  simp only [piecesOK, Bool.and_eq_true, List.all_eq_true] at h
  obtain ⟨⟨hups, hpart⟩, hpieces⟩ := h
  obtain ⟨hcov, hlt, hdis⟩ := partition_of_partitionCheck hpart
  simp only [List.length_map, List.getElem_map] at hcov hlt hdis
  let U : Fin ps.length → Set c.Space := fun i ↦ ↑(c.maskSet ps[i].mask)
  have hcheck (i : Fin ps.length) := hpieces ps[i] (List.getElem_mem _)
  simp only [pieceCheck, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at hcheck
  have hU (i : Fin ps.length) : IsClopen (U i) :=
    isClopen_of_clopenMask hups (hcheck i).1.1.2
  have hne (i : Fin ps.length) : (U i).Nonempty := by
    have h0 := (hcheck i).1.1.1
    obtain ⟨j, hj⟩ := Nat.exists_testBit_of_ne_zero (Nat.ne_of_beq_eq_false h0)
    exact ⟨⟨j, hlt i i.isLt j hj⟩, by simpa [U] using hj⟩
  have hd : Pairwise fun i j ↦ Disjoint (U i) (U j) := fun i j hij ↦
    Set.disjoint_left.mpr fun x hi hj ↦ by
      simp only [U, Finset.mem_coe, mem_maskSet, Fin.getElem_fin] at hi hj
      rw [hdis i j i.isLt j.isLt (Fin.val_ne_of_ne hij) x.val hi] at hj
      exact Bool.false_ne_true hj
  have hcov' (x : c.Space) : ∃ i, x ∈ U i := by
    obtain ⟨i, hi, h⟩ := hcov x
    exact ⟨⟨i, hi⟩, by simpa [U] using h⟩
  have hag (i : Fin ps.length) : ps[i].values.Agrees (U i) := by
    obtain ⟨e⟩ := nonempty_homotopyEquiv_of_pieceCheck hups (hcheck i).1.2 (hcheck i).2
    exact ps[i].data.agrees.of_homotopyEquiv e
  refine
    { simplyConnected := global_iff U hU hne hd hcov' _
        (FiniteT0.simplyConnectedSpace_iff_of_isClopen) (fun _ ↦ inferInstance)
        (fun _ ↦ inferInstance) fun i ↦ (hag i).simplyConnected
      aspherical := (FiniteT0.asphericalSpace_iff_forall_isClopen U hU hcov').trans <|
        (forall_congr' fun i ↦ (hag i).aspherical).trans Piece.every_eq_true.symm
      abelianFundamentalGroup :=
        (FiniteT0.abelianFundamentalGroupSpace_iff_forall_isClopen U hU hcov').trans <|
          (forall_congr' fun i ↦ (hag i).abelianFundamentalGroup).trans
            Piece.every_eq_true.symm
      finiteFundamentalGroup :=
        (FiniteT0.finiteFundamentalGroupSpace_iff_forall_isClopen U hU hcov').trans <|
          (forall_congr' fun i ↦ (hag i).finiteFundamentalGroup).trans Piece.every_eq_true.symm
      torsionFreeFundamentalGroup :=
        (FiniteT0.torsionFreeFundamentalGroupSpace_iff_forall_isClopen U hU hcov').trans <|
          (forall_congr' fun i ↦ (hag i).torsionFreeFundamentalGroup).trans
            Piece.every_eq_true.symm
      acyclic := global_iff U hU hne hd hcov' _ (FiniteT0.acyclicSpace_iff_of_isClopen)
        (fun _ ↦ CWComplexes.acyclic_connected) (fun h ↦ h.pathConnected.nonempty)
        fun i ↦ (hag i).acyclic
      rationallyAcyclic := global_iff U hU hne hd hcov' _
        (FiniteT0.rationallyAcyclicSpace_iff_of_isClopen)
        (fun _ ↦ CWComplexes.rationallyAcyclic_connected) (fun h ↦ h.pathConnected.nonempty)
        fun i ↦ (hag i).rationallyAcyclic
      torsionFreeHomology :=
        (FiniteT0.torsionFreeHomologySpace_iff_forall_isClopen U hU hd hcov').trans <|
          (forall_congr' fun i ↦ (hag i).torsionFreeHomology).trans Piece.every_eq_true.symm
      trivialFirstHomology :=
        (FiniteT0.trivialFirstHomologySpace_iff_forall_isClopen U hU hd hcov').trans <|
          (forall_congr' fun i ↦ (hag i).trivialFirstHomology).trans Piece.every_eq_true.symm }

/-! ### Realisation of a word -/

/-- The space of the code `c` realises the row encoded by `w`. -/
def RealisesWord32 (c : Code) (w : ℕ) : Prop :=
  ∀ i : Fin 32, (coordinate i).holds c.Space ↔ w.testBit i = true

theorem RealisesWord32.mem {c : Code} {w : ℕ} (h : c.RealisesWord32 w) :
    wordRow32 w ∈ realisedRows :=
  ⟨c.Space, inferInstance, inferInstance, inferInstance, h⟩

private theorem cheap_case {p : Property} {b : Bool} {w j : ℕ}
    (hp : c.cheapCheck p = some b) (hb : b = bit w j) : p.holds c.Space ↔ w.testBit j = true := by
  rw [holds_iff_of_cheapCheck hp, hb, bit_eq_testBit]

/-- A proposition agreeing with a Boolean agrees with a bit equal to it. -/
theorem iff_bit_of_eq {P : Prop} {b : Bool} {w j : ℕ} (h : P ↔ b = true) (hb : b = bit w j) :
    P ↔ w.testBit j = true := by
  rw [h, hb, bit_eq_testBit]

/-- **Realisation from the cheap tests, five map coordinates, the Euler number and the homotopy
values.** -/
theorem realisesWord32_of (w : ℕ) (hcheap : c.cheapAgrees w = true)
    (hrigid : RigidSpace c.Space ↔ w.testBit 6 = true)
    (habel : AbelianHomeomorphismGroup c.Space ↔ w.testBit 7 = true)
    (hfpp : FixedPointProperty c.Space ↔ w.testBit 19 = true)
    (hhfpp : HomeomorphismFixedPointProperty c.Space ↔ w.testBit 20 = true)
    (hh : AdmitsHSpaceStructure c.Space ↔ w.testBit 21 = true)
    (heuler : (c.euler == 0) = bit w 31) {v : HomotopyValues} (hv : v.Agrees c.Space)
    (hw : v.matchesWord w = true) : c.RealisesWord32 w := by
  simp only [cheapAgrees, Bool.and_eq_true, beq_iff_eq] at hcheap
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩, h13⟩, h14⟩,
    h15⟩, h16⟩, h17⟩, h18⟩ := hcheap
  simp only [HomotopyValues.matchesWord, Bool.and_eq_true, beq_iff_eq] at hw
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h22, h23⟩, h24⟩, h25⟩, h26⟩, h27⟩, h28⟩, h29⟩, h30⟩ := hw
  intro i
  fin_cases i
  exacts [cheap_case (p := .discrete) rfl h0, cheap_case (p := .indiscrete) rfl h1,
    cheap_case (p := .empty) rfl h2, cheap_case (p := .sizeOne) rfl h3,
    cheap_case (p := .almostDiscrete) rfl h4, cheap_case (p := .uniquelyHomogeneous) rfl h5,
    hrigid, habel, cheap_case (p := .normal) rfl h8, cheap_case (p := .completelyNormal) rfl h9,
    cheap_case (p := .semiregular) rfl h10, cheap_case (p := .extremallyDisconnected) rfl h11,
    cheap_case (p := .dimAtMostOne) rfl h12, cheap_case (p := .connected) rfl h13,
    cheap_case (p := .hereditarilyConnected) rfl h14, cheap_case (p := .hyperconnected) rfl h15,
    cheap_case (p := .ultraconnected) rfl h16, cheap_case (p := .biconnected) rfl h17,
    cheap_case (p := .hasDispersionPoint) rfl h18, hfpp, hhfpp, hh,
    iff_bit_of_eq hv.simplyConnected h22, iff_bit_of_eq hv.aspherical h23,
    iff_bit_of_eq hv.abelianFundamentalGroup h24, iff_bit_of_eq hv.finiteFundamentalGroup h25,
    iff_bit_of_eq hv.torsionFreeFundamentalGroup h26, iff_bit_of_eq hv.acyclic h27,
    iff_bit_of_eq hv.rationallyAcyclic h28, iff_bit_of_eq hv.torsionFreeHomology h29,
    iff_bit_of_eq hv.trivialFirstHomology h30,
    (c.eulerCharacteristicZeroSpace_iff).trans (by
      rw [← bit_eq_testBit, ← heuler, beq_iff_eq])]

/-- **Realisation from a partition into pieces.** The homotopy values are those of
`Piece.combine ps`. -/
theorem realisesWord32_of_pieces (w : ℕ) (hcheap : c.cheapAgrees w = true)
    (hrigid : RigidSpace c.Space ↔ w.testBit 6 = true)
    (habel : AbelianHomeomorphismGroup c.Space ↔ w.testBit 7 = true)
    (hfpp : FixedPointProperty c.Space ↔ w.testBit 19 = true)
    (hhfpp : HomeomorphismFixedPointProperty c.Space ↔ w.testBit 20 = true)
    (hh : AdmitsHSpaceStructure c.Space ↔ w.testBit 21 = true)
    (heuler : (c.euler == 0) = bit w 31) {ups : List ℕ} {ps : List Piece}
    (hps : c.piecesOK ups ps = true) (hw : (Piece.combine ps).matchesWord w = true) :
    c.RealisesWord32 w :=
  c.realisesWord32_of w hcheap hrigid habel hfpp hhfpp hh heuler (agrees_of_piecesOK hps) hw

/-- **Realisation from a 23-coordinate certificate.** The 23-coordinate word `u` must agree with
`w` on bits `0`–`21` and have the Euler bit of `w` as its bit `22`. -/
theorem realisesWord32_of_realisesWord {u w : ℕ} (h : c.RealisesWord u)
    (hlow : u % 2 ^ 22 = w % 2 ^ 22) (heuler : u.testBit 22 = w.testBit 31)
    {v : HomotopyValues} (hv : v.Agrees c.Space) (hw : v.matchesWord w = true) :
    c.RealisesWord32 w := by
  have hbit (j : ℕ) (hj : j < 22) : u.testBit j = w.testBit j := by
    have := congrArg (fun m ↦ m.testBit j) hlow
    simp only [Nat.testBit_mod_two_pow] at this
    simpa [hj] using this
  have hp (j : ℕ) (hj : j < 22) : (projected ⟨j, by omega⟩).holds c.Space ↔
      w.testBit j = true := by
    rw [← hbit j hj]
    exact h ⟨j, by omega⟩
  simp only [HomotopyValues.matchesWord, Bool.and_eq_true, beq_iff_eq] at hw
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h22, h23⟩, h24⟩, h25⟩, h26⟩, h27⟩, h28⟩, h29⟩, h30⟩ := hw
  intro i
  fin_cases i
  exacts [hp 0 (by omega), hp 1 (by omega), hp 2 (by omega), hp 3 (by omega), hp 4 (by omega),
    hp 5 (by omega), hp 6 (by omega), hp 7 (by omega), hp 8 (by omega), hp 9 (by omega),
    hp 10 (by omega), hp 11 (by omega), hp 12 (by omega), hp 13 (by omega), hp 14 (by omega),
    hp 15 (by omega), hp 16 (by omega), hp 17 (by omega), hp 18 (by omega), hp 19 (by omega),
    hp 20 (by omega), hp 21 (by omega),
    iff_bit_of_eq hv.simplyConnected h22, iff_bit_of_eq hv.aspherical h23,
    iff_bit_of_eq hv.abelianFundamentalGroup h24, iff_bit_of_eq hv.finiteFundamentalGroup h25,
    iff_bit_of_eq hv.torsionFreeFundamentalGroup h26, iff_bit_of_eq hv.acyclic h27,
    iff_bit_of_eq hv.rationallyAcyclic h28, iff_bit_of_eq hv.torsionFreeHomology h29,
    iff_bit_of_eq hv.trivialFirstHomology h30, by rw [← heuler]; exact h 22]

/-! ### The Lefschetz shortcut -/

/-- **Lefschetz.** A code whose homotopy values say it is rationally acyclic has the fixed-point
property. -/
theorem fixedPointProperty_of_agrees {v : HomotopyValues} (hv : v.Agrees c.Space)
    (h : v.rationallyAcyclic = true) : FixedPointProperty c.Space :=
  have : RationallyAcyclicSpace c.Space := hv.rationallyAcyclic.mpr h
  FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace c.Space

/-- The fixed-point coordinate of a rationally acyclic code, for `realisesWord32_of`. -/
theorem fpp_iff_of_agrees {v : HomotopyValues} (hv : v.Agrees c.Space)
    (h : v.rationallyAcyclic = true) {w : ℕ} (hb : bit w 19 = true) :
    FixedPointProperty c.Space ↔ w.testBit 19 = true :=
  iff_bit_of_true (fixedPointProperty_of_agrees hv h) hb

end Code

end TopologyByExample.FinitePoset
