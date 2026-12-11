/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.GetD
public import TopologyByExample.Slices.SparseBounds
public import TopologyByExample.Slices.FiniteT0.DecideProfile
public import TopologyByExample.Slices.FiniteT0.DismantleCode
public import TopologyByExample.Slices.FiniteT0.EulerCode

/-!
# Witnesses for the projected finite T₀ rows

The finite-space study projects the 32 coordinates of `TopologyByExample.FinitePoset.Property`
onto the 23 that are not homotopy invariants of the fundamental group or of homology
(`projected`). A row of 23 values is *realised* when some finite T₀ space has exactly these
values (`realisedProjections`). A row is encoded by a natural number below `2 ^ 23`, whose bit
`i` is the value of coordinate `i` (`wordRow`).

`Code.realisesWord_of` reduces the realisation of a row by the space of a poset code to the
seventeen cheap tests of `Slices.FiniteT0.Decide`, computed together (`Code.cheapAgrees`), the
computed Euler number, and the six remaining coordinates; the generated witness modules supply
these from dismantling certificates, explicit maps given as lists of labels (`Code.isMapList`),
and the map-search certificates of `Slices.FiniteT0.MapSearchCode`. `le_ncard_of_allRealised`
turns a duplicate-free list of realised words into a lower bound for the number of realised rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

/-- The 23 projected coordinates: all but the nine coordinates about the fundamental group and
homology. -/
def projected : Fin 23 → Property :=
  ![.discrete, .indiscrete, .empty, .sizeOne, .almostDiscrete, .uniquelyHomogeneous, .rigid,
    .abelianHomeomorphismGroup, .normal, .completelyNormal, .semiregular,
    .extremallyDisconnected, .dimAtMostOne, .connected, .hereditarilyConnected, .hyperconnected,
    .ultraconnected, .biconnected, .hasDispersionPoint, .fixedPointProperty,
    .homeomorphismFixedPointProperty, .hSpace, .eulerCharacteristicZero]

/-- The number whose digits in base `2 ^ 200`, least significant first, are the entries of the
list. Generated files write long numerals this way, to keep their lines short. -/
def ofLimbs : List ℕ → ℕ
  | [] => 0
  | a :: l => a + 2 ^ 200 * ofLimbs l

/-- The rows of projected values realised by finite T₀ spaces. -/
def realisedProjections : Set (Slices.Row 23) :=
  {r | ∃ (X : Type) (_ : TopologicalSpace X), Finite X ∧ T0Space X ∧
    ∀ i, (projected i).holds X ↔ r i = true}

/-- The row encoded by `w`: coordinate `i` has the value of bit `i`. -/
def wordRow (w : ℕ) : Slices.Row 23 := fun i ↦ w.testBit i

/-- Every word of the list encodes a realised row. -/
def AllRealised (l : List ℕ) : Prop := ∀ w ∈ l, wordRow w ∈ realisedProjections

theorem AllRealised.nil : AllRealised [] := by simp [AllRealised]

theorem AllRealised.cons {w : ℕ} {l : List ℕ} (hw : wordRow w ∈ realisedProjections)
    (hl : AllRealised l) : AllRealised (w :: l) :=
  List.forall_mem_cons.mpr ⟨hw, hl⟩

theorem AllRealised.append {l l' : List ℕ} (hl : AllRealised l) (hl' : AllRealised l') :
    AllRealised (l ++ l') :=
  List.forall_mem_append.mpr ⟨hl, hl'⟩

/-- **Lower bound.** A duplicate-free list of realised words below `2 ^ 23` gives as many
realised rows. -/
theorem le_ncard_of_allRealised {l : List ℕ} (hl : AllRealised l) (hnd : l.Nodup)
    (hlt : ∀ w ∈ l, w < 2 ^ 23) : l.length ≤ realisedProjections.ncard := by
  have hmem (i : Fin l.length) : l.getD i 0 ∈ l := by
    rw [List.getD_eq_getElem _ _ i.isLt]
    exact List.getElem_mem _
  refine Slices.Sparse.le_ncard_of_witnesses _ (fun i ↦ wordRow (l.getD i 0))
    (Slices.Sparse.bitRows_injective (fun i : Fin l.length ↦ l.getD i 0)
      (fun i ↦ hlt _ (hmem i)) fun i j hij ↦ ?_) fun i ↦ hl _ (hmem i)
  simp only [List.getD_eq_getElem _ _ i.isLt, List.getD_eq_getElem _ _ j.isLt] at hij
  exact Fin.ext ((List.Nodup.getElem_inj_iff hnd).mp hij)

namespace Code

/-- The space of the code `c` realises the row encoded by `w`. -/
def RealisesWord (c : Code) (w : ℕ) : Prop :=
  ∀ i : Fin 23, (projected i).holds c.Space ↔ w.testBit i = true

theorem RealisesWord.mem {c : Code} {w : ℕ} (h : c.RealisesWord w) :
    wordRow w ∈ realisedProjections :=
  ⟨c.Space, inferInstance, inferInstance, inferInstance, h⟩

/-- The seventeen cheap tests agree with the bits of `w`. -/
def cheapAgrees (c : Code) (w : ℕ) : Bool :=
  c.checkDiscrete == bit w 0 && c.checkIndiscrete == bit w 1 && c.checkEmpty == bit w 2 &&
    c.checkSizeOne == bit w 3 && c.checkAlmostDiscrete == bit w 4 &&
    c.checkUniquelyHomogeneous == bit w 5 && c.checkNormal == bit w 8 &&
    c.checkCompletelyNormal == bit w 9 && c.checkSemiregular == bit w 10 &&
    c.checkExtremallyDisconnected == bit w 11 && c.checkDimAtMostOne == bit w 12 &&
    c.checkConnected == bit w 13 && c.checkHereditarilyConnected == bit w 14 &&
    c.checkHyperconnected == bit w 15 && c.checkUltraconnected == bit w 16 &&
    c.checkBiconnected == bit w 17 && c.checkDispersionPoint == bit w 18

private theorem cheap_case {c : Code} {p : Property} {b : Bool} {w j : ℕ}
    (hp : c.cheapCheck p = some b) (hb : b = bit w j) : p.holds c.Space ↔ w.testBit j = true := by
  rw [holds_iff_of_cheapCheck hp, hb, bit_eq_testBit]

/-- A proposition that holds agrees with a set bit. -/
theorem iff_bit_of_true {P : Prop} {w j : ℕ} (h : P) (hb : bit w j = true) :
    P ↔ w.testBit j = true :=
  iff_of_true h (by rwa [← bit_eq_testBit])

/-- A proposition that fails agrees with a clear bit. -/
theorem iff_bit_of_false {P : Prop} {w j : ℕ} (h : ¬P) (hb : bit w j = false) :
    P ↔ w.testBit j = true :=
  iff_of_false h (by rw [← bit_eq_testBit, hb]; decide)

/-- **Realisation from the cheap tests and six further coordinates.** -/
theorem realisesWord_of (c : Code) (w : ℕ) (hcheap : c.cheapAgrees w = true)
    (hrigid : RigidSpace c.Space ↔ w.testBit 6 = true)
    (habel : AbelianHomeomorphismGroup c.Space ↔ w.testBit 7 = true)
    (hfpp : FixedPointProperty c.Space ↔ w.testBit 19 = true)
    (hhfpp : HomeomorphismFixedPointProperty c.Space ↔ w.testBit 20 = true)
    (hh : AdmitsHSpaceStructure c.Space ↔ w.testBit 21 = true)
    (heuler : (c.euler == 0) = bit w 22) : c.RealisesWord w := by
  simp only [cheapAgrees, Bool.and_eq_true, beq_iff_eq] at hcheap
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩, h13⟩, h14⟩,
    h15⟩, h16⟩, h17⟩, h18⟩ := hcheap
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
    (c.eulerCharacteristicZeroSpace_iff).trans (by
      rw [← bit_eq_testBit, ← heuler, beq_iff_eq])]

/-! ### The map properties of a code, from the order tests -/

variable {c : Code}

theorem rigidSpace_of_orderRigid (h : OrderRigid c.Space) : RigidSpace c.Space :=
  rigidSpace_iff.mpr h

theorem not_rigidSpace_of_not_orderRigid (h : ¬OrderRigid c.Space) : ¬RigidSpace c.Space :=
  fun h' ↦ h (rigidSpace_iff.mp h')

theorem abelian_of_orderAutomorphismsCommute (h : OrderAutomorphismsCommute c.Space) :
    AbelianHomeomorphismGroup c.Space :=
  abelianHomeomorphismGroup_iff.mpr h

theorem not_abelian_of_not_orderAutomorphismsCommute (h : ¬OrderAutomorphismsCommute c.Space) :
    ¬AbelianHomeomorphismGroup c.Space :=
  fun h' ↦ h (abelianHomeomorphismGroup_iff.mp h')

theorem hfpp_of_orderAutomorphismFixedPointProperty
    (h : OrderAutomorphismFixedPointProperty c.Space) :
    HomeomorphismFixedPointProperty c.Space :=
  homeomorphismFixedPointProperty_iff.mpr h

theorem not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (h : ¬OrderAutomorphismFixedPointProperty c.Space) :
    ¬HomeomorphismFixedPointProperty c.Space :=
  fun h' ↦ h (homeomorphismFixedPointProperty_iff.mp h')

theorem fpp_of_orderFixedPointProperty (h : OrderFixedPointProperty c.Space) :
    FixedPointProperty c.Space :=
  fixedPointProperty_iff.mpr h

theorem not_fpp_of_not_orderFixedPointProperty (h : ¬OrderFixedPointProperty c.Space) :
    ¬FixedPointProperty c.Space :=
  fun h' ↦ h (fixedPointProperty_iff.mp h')

/-! ### Explicit maps given as lists of labels -/

variable (c) in
/-- Whether the list `g` gives a self-map of the points of `c`: point `i` goes to `g[i]`. -/
def isMapList (g : List ℕ) : Bool :=
  Nat.beq g.length c.n && allIdx (fun _ v ↦ Nat.blt v c.n) g 0

variable (c) in
/-- Whether the map `g` preserves the order. -/
def monotoneList (g : List ℕ) : Bool :=
  allIdx (fun j r ↦ allIdx (fun i v ↦ !bit r i || bit (c.row (g.getD j 0)) v) g 0) c.rows 0

variable (c) in
/-- Whether the map `g` reflects the order. -/
def reflectsList (g : List ℕ) : Bool :=
  allIdx (fun j r ↦ allIdx (fun i v ↦ bit r i || !bit (c.row (g.getD j 0)) v) g 0) c.rows 0

/-- Whether the map `g` moves every point. -/
def freeList (g : List ℕ) : Bool := allIdx (fun i v ↦ !Nat.beq v i) g 0

/-- Whether the map `g` moves some point. -/
def movesList (g : List ℕ) : Bool := anyIdx (fun i v ↦ !Nat.beq v i) g 0

/-- Whether the maps `g` and `k` fail to commute at some point. -/
def noncommuteList (g k : List ℕ) : Bool :=
  anyIdx (fun i v ↦ !Nat.beq (g.getD v 0) (k.getD (g.getD i 0) 0)) k 0

/-- The self-map of the points of `c` given by a checked list. -/
def mapOfList {g : List ℕ} (hg : c.isMapList g = true) (x : c.Space) : c.Space :=
  ⟨g.getD x.val 0, by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    have hx : x.val < g.length := hg.1 ▸ x.lt
    have := allIdx_eq_true.mp hg.2 x.val hx
    rw [List.getD_eq_getElem _ _ hx]
    simpa using this⟩

theorem monotone_mapOfList {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (a b : c.Space) (hab : a ≤ b) :
    c.mapOfList hg a ≤ c.mapOfList hg b := by
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have hb := (allIdx_points (P := fun b : c.Space ↦ allIdx (fun i v ↦ !bit (c.row b.val) i ||
      bit (c.row (g.getD b.val 0)) v) g 0 = true) fun _ ↦ Iff.rfl).mp hm b
  have ha := allIdx_eq_true.mp hb a.val (hlen ▸ a.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0] at ha
  simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at ha
  rcases ha with ha | ha
  · exact absurd hab (by rw [Code.le_iff_testBit, ha]; decide)
  · exact ha

theorem reflects_mapOfList {g : List ℕ} (hg : c.isMapList g = true)
    (hr : c.reflectsList g = true) (a b : c.Space) (hab : c.mapOfList hg a ≤ c.mapOfList hg b) :
    a ≤ b := by
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have hb := (allIdx_points (P := fun b : c.Space ↦ allIdx (fun i v ↦ bit (c.row b.val) i ||
      !bit (c.row (g.getD b.val 0)) v) g 0 = true) fun _ ↦ Iff.rfl).mp hr b
  have ha := allIdx_eq_true.mp hb a.val (hlen ▸ a.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0] at ha
  simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at ha
  rcases ha with ha | ha
  · exact ha
  · exact absurd hab (by rw [Code.le_iff_testBit]; exact fun h ↦ by simp_all [mapOfList])

/-- **No fixed-point property from an explicit monotone map without fixed points.** -/
theorem not_orderFixedPointProperty_of_lists {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (hfree : freeList g = true) :
    ¬OrderFixedPointProperty c.Space := by
  intro h
  obtain ⟨x, hx⟩ := h (c.mapOfList hg) (monotone_mapOfList hg hm)
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have := allIdx_eq_true.mp hfree x.val (hlen ▸ x.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0] at this
  have hv : g.getD x.val 0 = x.val := congrArg Space.val hx
  rw [hv] at this
  simp at this

/-- An order automorphism from a list checked to be a monotone and order-reflecting
self-map. -/
theorem exists_perm_of_lists {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (hr : c.reflectsList g = true) :
    ∃ σ : Equiv.Perm c.Space, PreservesOrder σ ∧ ∀ x, (σ x).val = g.getD x.val 0 := by
  have hinj : Function.Injective (c.mapOfList hg) := fun a b hab ↦
    le_antisymm (reflects_mapOfList hg hr a b hab.le) (reflects_mapOfList hg hr b a hab.ge)
  let σ := Equiv.ofBijective _ (Finite.injective_iff_bijective.mp hinj)
  exact ⟨σ, fun a b ↦ ⟨reflects_mapOfList hg hr a b, monotone_mapOfList hg hm a b⟩,
    fun _ ↦ rfl⟩

/-- **Failure of rigidity from an explicit automorphism moving a point.** -/
theorem not_orderRigid_of_lists {g : List ℕ} (hg : c.isMapList g = true)
    (hm : c.monotoneList g = true) (hr : c.reflectsList g = true)
    (hmove : movesList g = true) : ¬OrderRigid c.Space := by
  obtain ⟨σ, hσ, hval⟩ := exists_perm_of_lists hg hm hr
  intro h
  obtain ⟨i, hi, hne⟩ := anyIdx_eq_true.mp hmove
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have := hval ⟨i, hlen ▸ hi⟩
  rw [h σ hσ, List.getD_eq_getElem _ _ hi] at this
  simp only [Nat.zero_add] at hne
  rw [← this] at hne
  simp at hne

/-- **Failure of the fixed-point property for automorphisms from an explicit automorphism
without fixed points.** -/
theorem not_orderAutomorphismFixedPointProperty_of_lists {g : List ℕ}
    (hg : c.isMapList g = true) (hm : c.monotoneList g = true) (hr : c.reflectsList g = true)
    (hfree : freeList g = true) : ¬OrderAutomorphismFixedPointProperty c.Space := by
  obtain ⟨σ, hσ, hval⟩ := exists_perm_of_lists hg hm hr
  intro h
  obtain ⟨x, hx⟩ := h σ hσ
  have hlen : g.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
    exact hg.1
  have := allIdx_eq_true.mp hfree x.val (hlen ▸ x.lt)
  rw [Nat.zero_add, ← List.getD_eq_getElem _ 0, ← hval, hx] at this
  simp at this

/-- **Failure of commutation from two explicit automorphisms that do not commute.** -/
theorem not_orderAutomorphismsCommute_of_lists {g k : List ℕ}
    (hg : c.isMapList g = true) (hgm : c.monotoneList g = true) (hgr : c.reflectsList g = true)
    (hk : c.isMapList k = true) (hkm : c.monotoneList k = true) (hkr : c.reflectsList k = true)
    (hnc : noncommuteList g k = true) : ¬OrderAutomorphismsCommute c.Space := by
  obtain ⟨σ, hσ, hσv⟩ := exists_perm_of_lists hg hgm hgr
  obtain ⟨τ, hτ, hτv⟩ := exists_perm_of_lists hk hkm hkr
  intro h
  obtain ⟨i, hi, hne⟩ := anyIdx_eq_true.mp hnc
  have hlen : k.length = c.n := by
    simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hk
    exact hk.1
  let x : c.Space := ⟨i, hlen ▸ hi⟩
  have hcomm := congrArg Space.val (h σ τ hσ hτ x)
  rw [hσv, hτv, hτv, hσv] at hcomm
  simp only [Nat.zero_add, ← List.getD_eq_getElem _ 0 hi] at hne
  rw [hcomm] at hne
  simp [x] at hne

/-- The empty space has no fixed-point property and every automorphism property but the
fixed-point property for homeomorphisms. -/
theorem not_fpp_of_n_eq_zero (h : c.n = 0) : ¬FixedPointProperty c.Space := by
  intro hf
  obtain ⟨x, -⟩ := hf.out id continuous_id
  exact absurd x.lt (by omega)

/-- An empty code is rigid. -/
theorem rigidSpace_of_n_eq_zero (h : c.n = 0) : RigidSpace c.Space :=
  ⟨fun e ↦ Homeomorph.ext fun x ↦ absurd x.lt (by omega)⟩

/-- An empty code has commuting homeomorphisms. -/
theorem abelian_of_n_eq_zero (h : c.n = 0) : AbelianHomeomorphismGroup c.Space :=
  ⟨fun e f ↦ Homeomorph.ext fun x ↦ absurd x.lt (by omega)⟩

/-- An empty code has no homeomorphism with a fixed point. -/
theorem not_hfpp_of_n_eq_zero (h : c.n = 0) : ¬HomeomorphismFixedPointProperty c.Space := by
  intro hf
  obtain ⟨x, -⟩ := hf.out (Homeomorph.refl _)
  exact absurd x.lt (by omega)

end Code

end TopologyByExample.FinitePoset
