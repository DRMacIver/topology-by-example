/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataPower
public import TopologyByExample.Theorems.DenseStrataCovers
import Mathlib.Topology.Separation.Connected

/-!
# Dense stratifications of several sheets

We take copies of a space, indexed by a set `J`, whose corresponding points have the same
neighbourhoods, and refine this topology by a dense stratification. If the index order of the
stratification is connected then the refinement has the same continuous maps to regular spaces.
Thus a continuous real function takes the same value at corresponding points, although the
refinement may be Hausdorff. We also describe paths in the refinement of copies of a power.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- Two elements are joined by a chain of comparable elements. -/
abbrev OrderConnected (P : Type*) [PartialOrder P] : Prop :=
  ∀ p q : P, Relation.ReflTransGen (fun a b ↦ a ≤ b ∨ b ≤ a) p q

namespace DenseStrata

variable {X P : Type*} [TopologicalSpace X] [PartialOrder P] (D : DenseStrata X P)

/-- For a connected order the refinement has the same continuous maps to regular spaces. -/
theorem continuous_iff_of_orderConnected (hP : OrderConnected P) {Y : Type*} [TopologicalSpace Y]
    [RegularSpace Y] {f : X → Y} : Continuous (f ∘ D.forget) ↔ Continuous f := by
  refine ⟨fun hf ↦ ?_, fun hf ↦ hf.comp D.continuous_forget⟩
  refine continuous_iff_continuousAt.2 fun x ↦
    ((closed_nhds_basis (f x)).tendsto_right_iff).2 fun N hN ↦ ?_
  have hfx : ∀ y, Tendsto (f ∘ D.forget) (𝓝 (D.forget.symm y)) (𝓝 (f y)) := fun y ↦
    hf.continuousAt.tendsto
  obtain ⟨U, hU, hxU, hUN⟩ := D.mem_nhds_iff.1 (hfx x hN.1)
  refine mem_of_superset (hU.mem_nhds hxU) fun y hy ↦ ?_
  have key : ∀ q, ∀ z ∈ U, D.rank z = q → f z ∈ N := fun q ↦ by
    induction hP (D.rank x) q with
    | refl => exact fun z hz hzr ↦ hUN z hz hzr.ge
    | @tail p q _ hpq ih =>
      intro z hz hzr
      rcases hpq with hpq | hpq
      · refine hN.2.closure_subset (mem_closure_iff_nhds.2 fun T hT ↦ ?_)
        obtain ⟨T', ⟨hT', hT'c⟩, hTT⟩ := (closed_nhds_basis (f z)).mem_iff.1 hT
        obtain ⟨W, hW, hzW, hWT⟩ := D.mem_nhds_iff.1 (hfx z hT')
        obtain ⟨w, hw, hwp⟩ :=
          (D.dense_fibre p).inter_open_nonempty (W ∩ U) (hW.inter hU) ⟨z, hzW, hz⟩
        have hwT : f w ∈ T' := mem_of_mem_closure_of_tendsto
          (D.mem_closure_fibre (y := D.forget.symm w) (p := q) (hW.inter hU) hw
            ((show D.rank w = p from hwp).trans_le hpq))
          (hfx w) hT'c fun v hv ↦ hWT v hv.1.1 (hzr.trans hv.2.symm).le
        exact ⟨f w, hTT hwT, ih w hw.2 hwp⟩
      · exact mem_of_mem_closure_of_tendsto
          (D.mem_closure_fibre (y := D.forget.symm z) (p := p) hU hz (hzr.trans_le hpq))
          (hfx z) hN.2 fun v hv ↦ ih v hv.1 hv.2
  exact key _ y hy rfl

theorem pseudocompactSpace_iff_of_orderConnected (hP : OrderConnected P) :
    PseudocompactSpace D.Space ↔ PseudocompactSpace X := by
  refine ⟨fun h ↦ ⟨fun f ↦ ?_⟩, fun h ↦ ⟨fun f ↦ ?_⟩⟩
  · simpa [range_comp] using h.bddAbove_and_bddBelow_range (f.comp ⟨_, D.continuous_forget⟩)
  · simpa [range_comp] using h.bddAbove_and_bddBelow_range
      ⟨f ∘ D.forget.symm, (D.continuous_iff_of_orderConnected hP).1 f.continuous⟩

/-- The closure of an upper set consists of points compatible with its least element. -/
theorem exists_ge_of_mem_closure {p : P} {y : D.Space}
    (hy : y ∈ closure {z : D.Space | p ≤ D.rank (D.forget z)}) :
    ∃ q, p ≤ q ∧ D.rank (D.forget y) ≤ q := by
  obtain ⟨z, hz, hpz⟩ := mem_closure_iff.1 hy _
    (D.isOpen_basic isOpen_univ (D.rank (D.forget y))) ⟨mem_univ _, le_rfl⟩
  exact ⟨_, hpz, hz.2⟩

/-- The stratum of an element that is not maximal is nowhere dense. -/
theorem isNowhereDense_fibre {p : P} (hp : ∃ q, p < q) :
    IsNowhereDense (D.forget ⁻¹' (D.rank ⁻¹' {p})) := by
  have hle : ∀ y ∈ closure (D.forget ⁻¹' (D.rank ⁻¹' {p})), D.rank (D.forget y) ≤ p :=
    fun y hy ↦ by
      obtain ⟨z, hz, hzp⟩ := mem_closure_iff.1 hy _
        (D.isOpen_basic isOpen_univ (D.rank (D.forget y))) ⟨mem_univ _, le_rfl⟩
      exact hz.2.trans_eq hzp
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  obtain ⟨U, hU, hyU, hUs⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  obtain ⟨q, hq⟩ := hp
  obtain ⟨z, hz, hzq⟩ := (D.dense_fibre q).inter_open_nonempty U hU ⟨_, hyU⟩
  have hzq : D.rank z = q := hzq
  have := hle _ (hUs (D.forget.symm z) hz
    (((hle y (interior_subset hy)).trans hq.le).trans_eq hzq.symm))
  exact (hzq.symm.trans_le this).not_gt hq

end DenseStrata

/-- Copies of a space, with corresponding points topologically indistinguishable. -/
def Sheets (X J : Type*) := X × J

namespace Sheets

variable {X J : Type*} [TopologicalSpace X]

/-- The projection to the space. -/
def fst (x : Sheets X J) : X := x.1

instance : TopologicalSpace (Sheets X J) := .induced fst inferInstance

theorem isInducing_fst : IsInducing (fst : Sheets X J → X) := ⟨rfl⟩

theorem continuous_fst : Continuous (fst : Sheets X J → X) := isInducing_fst.continuous

omit [TopologicalSpace X] in
theorem surjective_fst [Nonempty J] : Function.Surjective (fst : Sheets X J → X) := fun x ↦
  let ⟨j⟩ := ‹Nonempty J›
  ⟨(x, j), rfl⟩

instance [PseudoMetrizableSpace X] : PseudoMetrizableSpace (Sheets X J) :=
  isInducing_fst.pseudoMetrizableSpace

instance [SecondCountableTopology X] : SecondCountableTopology (Sheets X J) :=
  isInducing_fst.secondCountableTopology

instance [RegularSpace X] : RegularSpace (Sheets X J) := isInducing_fst.regularSpace

theorem isOpen_iff {s : Set (Sheets X J)} : IsOpen s ↔ ∃ U, IsOpen U ∧ fst ⁻¹' U = s :=
  isInducing_fst.isOpen_iff

/-- A set that is dense in one sheet is dense. -/
theorem dense_of_sheet {s : Set (Sheets X J)} (j : J) (h : Dense {x : X | ((x, j) : X × J) ∈ s}) :
    Dense s := by
  refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
  obtain ⟨U, hU, rfl⟩ := isOpen_iff.1 hO
  obtain ⟨y, hy, hys⟩ := h.inter_open_nonempty U hU ⟨fst x, hx⟩
  exact ⟨(y, j), hy, hys⟩

end Sheets

namespace SheetStrata

open DenseStrata

variable {X J P : Type*} [TopologicalSpace X] [PartialOrder P] (D : DenseStrata (Sheets X J) P)

/-- The projection to the space. -/
def proj (y : D.Space) : X := (D.forget y).1

theorem continuous_proj : Continuous (proj D) := Sheets.continuous_fst.comp D.continuous_forget

/-- A continuous real function takes the same value at corresponding points. -/
theorem not_functionallyHausdorffSpace (hP : OrderConnected P) [Nonempty X] [Nontrivial J] :
    ¬FunctionallyHausdorffSpace D.Space := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i, j, hij⟩ := exists_pair_ne J
  obtain ⟨f, hi, hj⟩ := FunctionallyHausdorffSpace.exists_continuousMap
    (D.forget.symm (x, i)) (D.forget.symm (x, j)) (D.forget.symm.injective.ne
      fun h ↦ hij (congrArg Prod.snd h))
  have hf : Continuous (f ∘ D.forget.symm) :=
    (D.continuous_iff_of_orderConnected hP).1 f.continuous
  have hin : Inseparable (show Sheets X J from (x, i)) (show Sheets X J from (x, j)) :=
    Sheets.isInducing_fst.inseparable_iff.1 rfl
  have := (hin.map hf).eq
  exact zero_ne_one (hi.symm.trans (this.trans hj))

/-- Points with different projections, or over which the strata are incompatible, are separated. -/
theorem t2Space [T2Space X] (h : ∀ x : X, ∀ i j : J, i ≠ j →
    ∀ s, D.rank (x, i) ≤ s → ¬D.rank (x, j) ≤ s) : T2Space D.Space := by
  refine ⟨fun y w hyw ↦ ?_⟩
  by_cases hx : proj D y = proj D w
  · have hij : (D.forget y).2 ≠ (D.forget w).2 := fun h' ↦
      hyw (D.forget.injective (Prod.ext hx h'))
    refine ⟨_, _, D.isOpen_basic isOpen_univ (D.rank (D.forget y)),
      D.isOpen_basic isOpen_univ (D.rank (D.forget w)), ⟨mem_univ _, le_rfl⟩,
      ⟨mem_univ _, le_rfl⟩, disjoint_left.2 fun v hv hv' ↦ ?_⟩
    have hw : D.forget w = ((D.forget y).1, (D.forget w).2) := Prod.ext hx.symm rfl
    refine h (D.forget y).1 _ _ hij _ hv.2 ?_
    exact hw ▸ hv'.2
  · obtain ⟨U, V, hU, hV, hyU, hwV, hUV⟩ := t2_separation hx
    exact ⟨_, _, hU.preimage (continuous_proj D), hV.preimage (continuous_proj D), hyU, hwV,
      hUV.preimage _⟩

/-- The same for closed neighbourhoods. -/
theorem t25Space [T3Space X] (h : ∀ x : X, ∀ i j : J, i ≠ j → ∀ s q q', D.rank (x, i) ≤ q →
    s ≤ q → D.rank (x, j) ≤ q' → ¬s ≤ q') : T25Space D.Space := by
  refine ⟨fun y w hyw ↦ ?_⟩
  by_cases hx : proj D y = proj D w
  · have hij : (D.forget y).2 ≠ (D.forget w).2 := fun h' ↦
      hyw (D.forget.injective (Prod.ext hx h'))
    have hn : ∀ v : D.Space, {z : D.Space | D.rank (D.forget v) ≤ D.rank (D.forget z)} ∈ 𝓝 v :=
      fun v ↦ D.mem_nhds_iff.2 ⟨univ, isOpen_univ, mem_univ _, fun _ _ h ↦ h⟩
    refine (Filter.disjoint_iff).2 ⟨_, mem_lift' (hn y), _, mem_lift' (hn w),
      disjoint_left.2 fun v hv hv' ↦ ?_⟩
    obtain ⟨q, hq, hvq⟩ := D.exists_ge_of_mem_closure hv
    obtain ⟨q', hq', hvq'⟩ := D.exists_ge_of_mem_closure hv'
    have hw : D.forget w = ((D.forget y).1, (D.forget w).2) := Prod.ext hx.symm rfl
    exact h (D.forget y).1 _ _ hij _ q q' hq hvq (hw ▸ hq') hvq'
  · exact Tendsto.disjoint
      ((continuous_proj D).continuousAt.tendsto.lift'_closure (continuous_proj D))
      (disjoint_lift'_closure_nhds.2 hx)
      ((continuous_proj D).continuousAt.tendsto.lift'_closure (continuous_proj D))

/-- One sheet with the topology it inherits. -/
def sheet (j : J) (h : ∀ p, Dense {x : X | D.rank (x, j) = p}) : DenseStrata X P where
  rank x := D.rank (x, j)
  dense_fibre := h

theorem continuous_sheet (j : J) (h : ∀ p, Dense {x : X | D.rank (x, j) = p}) :
    Continuous fun x : (sheet D j h).Space ↦ D.forget.symm ((sheet D j h).forget x, j) :=
  continuous_iff_continuousAt.2 fun x ↦ by
    intro s hs
    obtain ⟨U, hU, hxU, hUs⟩ := D.mem_nhds_iff.1 hs
    obtain ⟨V, hV, rfl⟩ := Sheets.isOpen_iff.1 hU
    exact (sheet D j h).mem_nhds_iff.2 ⟨V, hV, hxU, fun y hy hr ↦ hUs _ hy hr⟩

/-- If the space is totally disconnected and the sheets are finitely many then the refinement is
totally disconnected. -/
theorem totallyDisconnectedSpace [TotallyDisconnectedSpace X] [Finite J] [T1Space D.Space] :
    TotallyDisconnectedSpace D.Space := by
  refine ⟨fun S _ hS ↦ ?_⟩
  by_contra hne
  rw [not_subsingleton_iff] at hne
  have hx : (proj D '' S).Subsingleton :=
    (hS.image _ (continuous_proj D).continuousOn).subsingleton
  have hf : S.Finite := by
    refine Finite.of_finite_image (f := fun y ↦ (D.forget y).2) (toFinite _) fun y hy w hw h ↦ ?_
    exact D.forget.injective (Prod.ext (hx ⟨y, hy, rfl⟩ ⟨w, hw, rfl⟩) h)
  exact (hS.infinite_of_nontrivial hne) hf

section Power

variable {A : Type*} [TopologicalSpace A] {D : DenseStrata (Sheets (ℕ → A) J) P}
  {t : J → P → ℕ → A} (ht : ∀ j p, ∀ x ∈ powerTail (t j p), D.rank (x, j) = p)
  {N : ℕ} {V : ℕ → Set A}

include ht

omit [PartialOrder P] in
theorem dense_sheet (j : J) (p : P) : Dense {x : ℕ → A | D.rank (x, j) = p} :=
  (dense_powerTail (t j p)).mono (ht j p)

/-- Each part of a box above a stratum is path connected: from each point a path immediately
enters the sheet `j`, whose part is path connected. -/
theorem isPathConnected_part [PathConnectedSpace A] [Nonempty J] (hVo : ∀ k, IsOpen (V k))
    (hV : ∀ k, IsPathConnected (V k)) (q : P) :
    IsPathConnected {y : D.Space | proj D y ∈ box N V ∧ q ≤ D.rank (D.forget y)} := by
  obtain ⟨j⟩ := ‹Nonempty J›
  let D' := sheet D j (dense_sheet ht j)
  have hD' : IsPathConnected (D'.part N V q) :=
    DenseStrata.isPathConnected_part (ht j) hVo hV q
  have hi := hD'.image (continuous_sheet D j (dense_sheet ht j))
  obtain ⟨c, hc⟩ := hi.nonempty
  have hsub : (fun x : D'.Space ↦ D.forget.symm (D'.forget x, j)) '' D'.part N V q ⊆
      {y : D.Space | proj D y ∈ box N V ∧ q ≤ D.rank (D.forget y)} := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  refine ⟨c, hsub hc, fun {y} hy ↦ ?_⟩
  obtain ⟨g, hg, hg0, hgt, hgN⟩ := exists_path_enter (proj D y) (t j (D.rank (D.forget y))) N
  classical
  let γ : I → D.Space := fun s ↦ D.forget.symm (g s, if s = 0 then (D.forget y).2 else j)
  have hr : ∀ s, D.rank (D.forget (γ s)) = D.rank (D.forget y) := fun s ↦ by
    by_cases hs : s = 0
    · subst hs
      have : γ 0 = y := D.forget.injective (Prod.ext hg0 (ite_eq_left rfl))
      rw [this]
    · have h0 : D.forget (γ s) = (g s, j) := Prod.ext rfl (ite_eq_right hs)
      rw [h0]
      exact ht j _ _ (hgt s (unitInterval.pos_iff_ne_zero.2 hs))
  have hγ : Continuous γ := continuous_iff_continuousAt.2 fun s ↦ D.continuousAt_of
    (Sheets.isInducing_fst.continuous_iff.2 (show Continuous (Sheets.fst ∘ fun s ↦
      ((g s, if s = 0 then (D.forget y).2 else j) : Sheets (ℕ → A) J)) from hg)).continuousAt
    (.of_forall fun u ↦ ((hr s).trans (hr u).symm).le)
  have hγ0 : γ 0 = y := D.forget.injective (Prod.ext hg0 (ite_eq_left rfl))
  have hb : ∀ s, g s ∈ box N V := fun s k hk ↦ (hgN s k hk).symm ▸ hy.1 k hk
  have hγ1 : γ 1 ∈ (fun x : D'.Space ↦ D.forget.symm (D'.forget x, j)) '' D'.part N V q := by
    refine ⟨D'.forget.symm (g 1), ⟨hb 1, ?_⟩, D.forget.injective
      (Prod.ext rfl (ite_eq_right one_ne_zero).symm)⟩
    have := ht j _ _ (hgt 1 zero_lt_one)
    exact hy.2.trans_eq this.symm
  refine ((hi.joinedIn _ hc _ hγ1).mono hsub).trans (JoinedIn.symm ?_)
  exact ⟨⟨⟨γ, hγ⟩, hγ0, rfl⟩, fun s ↦ ⟨hb s, hy.2.trans_eq (hr s).symm⟩⟩

theorem pathConnectedSpace [PathConnectedSpace A] [Nonempty J] [Nonempty P]
    (hP : OrderConnected P) : PathConnectedSpace D.Space := by
  have hpc : ∀ q : P, IsPathConnected {y : D.Space | q ≤ D.rank (D.forget y)} := fun q ↦ by
    simpa [box] using isPathConnected_part ht (N := 0) (V := fun _ ↦ univ)
      (fun _ ↦ isOpen_univ) (fun _ ↦ isPathConnected_univ) q
  have key : ∀ p q, ∀ y w : D.Space, D.rank (D.forget y) = p → D.rank (D.forget w) = q →
      Joined y w := fun p q ↦ by
    induction hP p q with
    | refl => exact fun y w hy hw ↦ ((hpc p).joinedIn y hy.ge w hw.ge).joined
    | @tail q r _ hqr ih =>
      intro y w hy hw
      obtain ⟨v, hv⟩ := (hpc q).nonempty
      obtain ⟨j⟩ := ‹Nonempty J›
      have hv : D.rank (D.forget (D.forget.symm (t j q, j))) = q :=
        ht j q _ ⟨0, fun _ _ ↦ rfl⟩
      refine (ih y _ hy hv).trans ?_
      rcases hqr with hqr | hqr
      · exact ((hpc q).joinedIn _ hv.ge w (hqr.trans_eq hw.symm)).joined
      · exact ((hpc r).joinedIn _ (hqr.trans_eq hv.symm) w hw.ge).joined
  obtain ⟨p⟩ := ‹Nonempty P›
  exact ⟨(hpc p).nonempty.to_type, fun y w ↦ key _ _ y w rfl rfl⟩

theorem locPathConnectedSpace [PathConnectedSpace A] [LocallyPathConnectedSpace A] :
    LocallyPathConnectedSpace D.Space := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨u, hu, hus⟩ ↦ mem_of_superset hu.1 hus⟩⟩⟩
  have : Nonempty J := ⟨(D.forget x).2⟩
  obtain ⟨O, hO, hxO, hOs⟩ := D.mem_nhds_iff.1 hs
  obtain ⟨U, hU, rfl⟩ := Sheets.isOpen_iff.1 hO
  obtain ⟨F, u, hu, huU⟩ := isOpen_pi_iff.1 hU _ hxO
  have hv : ∀ k, ∃ v : Set A, IsOpen v ∧ proj D x k ∈ v ∧ IsPathConnected v ∧
      (k ∈ F → v ⊆ u k) := fun k ↦ by
    by_cases hk : k ∈ F
    · obtain ⟨v, ⟨hvo, hxv, hvc⟩, hvu⟩ := (isOpen_isPathConnected_basis (proj D x k)).mem_iff.1
        ((hu k hk).1.mem_nhds (hu k hk).2)
      exact ⟨v, hvo, hxv, hvc, fun _ ↦ hvu⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, isPathConnected_univ, fun h ↦ (hk h).elim⟩
  choose v hvo hxv hvc hvu using hv
  refine ⟨{y | proj D y ∈ box (F.sup id + 1) v ∧ D.rank (D.forget x) ≤ D.rank (D.forget y)},
    ⟨?_, isPathConnected_part ht hvo hvc _⟩,
    fun y hy ↦ hOs y (huU fun k hk ↦ hvu k hk ?_) hy.2⟩
  · exact (D.isOpen_basic ((isOpen_box hvo).preimage Sheets.continuous_fst) _).mem_nhds
      ⟨fun k _ ↦ hxv k, le_rfl⟩
  · exact hy.1 k (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))

end Power

/-- Uncountably many disjoint segments lie in one stratum of one sheet. -/
theorem not_hasCountableDispersionSet {D : DenseStrata (Sheets (ℕ → I) J) P} [Nonempty J]
    [Nonempty P] {t : J → P → ℕ → I} (ht : ∀ j p, ∀ x ∈ powerTail (t j p), D.rank (x, j) = p) :
    ¬HasCountableDispersionSet D.Space := by
  obtain ⟨j⟩ := ‹Nonempty J›
  intro h
  obtain ⟨E, hE, h⟩ := h.exists_set
  have hi : Function.Injective fun x : (sheet D j (dense_sheet ht j)).Space ↦
      D.forget.symm ((sheet D j (dense_sheet ht j)).forget x, j) := fun x y hxy ↦
    congrArg Prod.fst hxy
  refine DenseStrata.not_hasCountableDispersionSet (ht j)
    (D := sheet D j (dense_sheet ht j)) ⟨_, hE.preimage hi, fun C hCE hC ↦ ?_⟩
  refine subsingleton_of_image hi _ (h _ ?_ (hC.image _ (continuous_sheet D j _).continuousOn))
  rintro _ ⟨x, hx, rfl⟩
  exact hCE hx

end SheetStrata

end TopologyByExample
