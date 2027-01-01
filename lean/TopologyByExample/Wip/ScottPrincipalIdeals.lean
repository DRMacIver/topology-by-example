/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SecondScottSobriety
import all TopologyByExample.Theorems.ScottRanks
import Mathlib.Data.Nat.Pairing

/-!
# Countable tests on principal ideals and Scott sobriety

Adapt the countable ranks and finite-chain argument of He and Zhang
(arXiv:2610.17759, Theorem 4.13). We only need to separate the order
on a countable union of principal ideals. The union need not be closed.
Record the ideal at each position of the finite chains together with the
usual finite covers. This traps each column in a compact set inside the union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology
open TopologyByExample.SecondScott

namespace TopologyByExample.ScottIdeals

variable {X : Type*} [TopologicalSpace X]

/-- A countable list of open sets detects the order within a point closure. -/
@[expose] def CountableTests (x : X) : Prop :=
  ∃ b : ℕ → Set X, (∀ i, IsOpen (b i)) ∧
    ∀ y z, SpecLE y x → SpecLE z x → (∀ i, y ∈ b i → z ∈ b i) → SpecLE y z

/-- A countable base of the relative topology provides the tests. -/
theorem countableTests_of_secondCountable (x : X)
    [SecondCountableTopology (closure ({x} : Set X))] : CountableTests x := by
  let C := closure ({x} : Set X)
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis C
  let p : C := ⟨x, specLE_refl x⟩
  obtain ⟨V, hv, -⟩ := hb.exists_subset_of_mem_open (mem_univ p) isOpen_univ
  obtain ⟨u, rfl⟩ := hc.exists_eq_range ⟨V, hv⟩
  choose b ho he using fun i ↦ isOpen_induced_iff.mp (hb.isOpen (mem_range_self i))
  refine ⟨b, ho, fun y z hy hz h ↦ specLE_iff_forall_isOpen.mpr ?_⟩
  intro U hu hyu
  obtain ⟨_, ⟨i, rfl⟩, hi, hs⟩ := hb.exists_subset_of_mem_open
    (show (⟨y, hy⟩ : C) ∈ Subtype.val ⁻¹' U from hyu) (hu.preimage continuous_subtypeVal)
  rw [← he i] at hi hs
  exact hs (show (⟨z, hz⟩ : C) ∈ Subtype.val ⁻¹' b i from h i hi)

private def pool (c : ℕ → X) : Set X := {x | ∃ i, SpecLE x (c i)}

private theorem combine (c : ℕ → X) (hc : ∀ i, CountableTests (c i)) :
    ∃ b : ℕ → Set X, (∀ j, IsOpen (b j)) ∧
      ∀ y z, z ∈ pool c → (∀ j, y ∈ b j → z ∈ b j) → SpecLE y z := by
  choose B ho hs using hc
  let U (i : ℕ) : ℕ → Set X
    | 0 => (closure ({c i} : Set X))ᶜ
    | j + 1 => B i j
  let b := Function.uncurry U ∘ Nat.pairEquiv.symm
  have eq (i j) : b (Nat.pairEquiv (i, j)) = U i j := by
    unfold b
    rw [Function.comp_apply, Equiv.symm_apply_apply]
    rfl
  refine ⟨b, ?_, ?_⟩
  · intro n
    obtain ⟨⟨i, j⟩, rfl⟩ := Nat.pairEquiv.surjective n
    rw [eq]
    cases j
    · exact isClosed_closure.isOpen_compl
    · exact ho _ _
  rintro y z ⟨i, hz⟩ h
  have ht (j) : y ∈ U i j → z ∈ U i j := eq i j ▸ h (Nat.pairEquiv (i, j))
  exact hs i y z (by by_contra hy; exact ht 0 hy hz) hz (fun j ↦ ht (j + 1))

/-- The rank induction needs only downward closure of the pool. Points
selected in layer `i` may start covering at a fixed later layer `i + offset`. -/
private theorem ranks [ScottTopologySpace X] (c : ℕ → X) (K M : ℕ → Set X)
    (hk : ∀ i, IsCompact (K i)) (ht : ∀ i, K (i + 1) ⊆ interior (K i))
    (hm : ∀ i, (M i).Nonempty) (hsub : ∀ i, M i ⊆ K i ∩ pool c)
    (offset : ℕ) (hmin : ∀ i, ∀ x ∈ K (i + offset) ∩ pool c, ∃ y ∈ M i, SpecLE y x)
    (α : OmegaOne) : ∀ i, (M i ∩ survivors M α).Nonempty := by
  have anti : Antitone K := antitone_nat_of_succ_le fun i ↦ (ht i).trans interior_subset
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro i
    rcases (Iio α).eq_empty_or_nonempty with he | hne
    · obtain ⟨x, hx⟩ := hm i
      refine ⟨x, hx, ?_⟩
      rw [survivors]
      exact fun β hβ ↦ False.elim (he.subset (show β ∈ Iio α from hβ))
    let r (n : ℕ) := (Finset.Iic n).sup (OmegaOne.enumIio α)
    have hr (n : ℕ) : r n < α :=
      (Finset.sup_lt_iff (bot_lt_of_lt hne.choose_spec)).mpr fun k _ ↦ OmegaOne.enumIio_lt hne k
    choose a ha using fun n ↦ ih (r n) (hr n) (i + offset + 1 + n)
    obtain ⟨d, hd, hda⟩ := SecondScott.lower_bound (hk (i + offset + 1)) isOpen_interior
      (ht (i + offset)) a
      (fun n ↦ anti (Nat.le_add_right _ _) (hsub _ (ha n).1).1)
    obtain ⟨k, -, hdk⟩ := hda 0
    obtain ⟨j, hj⟩ := (hsub _ (ha k).1).2
    obtain ⟨x, hx, hxd⟩ := hmin i d ⟨interior_subset hd, j, hdk.trans hj⟩
    refine ⟨x, hx, ?_⟩
    rw [survivors]
    intro β hβ n
    obtain ⟨l, hl⟩ := OmegaOne.exists_enumIio_eq hβ
    obtain ⟨k, hk, hdk⟩ := hda (max n l)
    have hle : β ≤ r k := hl ▸ Finset.le_sup (f := OmegaOne.enumIio α)
      (Finset.mem_Iic.mpr (le_trans (le_max_right _ _) hk))
    exact ⟨i + offset + 1 + k, by omega, a k, ⟨(ha k).1, survivors_antitone M hle (ha k).2⟩,
      hxd.trans hdk⟩

private theorem limit_chain (c : ℕ → X) (hc : ∀ i, CountableTests (c i))
    (K M : ℕ → Set X) (hk : ∀ i, IsCompact (K i))
    (hm : ∀ i, ∀ x ∈ M i, x ∈ K i ∩ pool c ∧ ∀ z ∈ K i, SpecLE z x → z = x)
    (h0 : ∀ a, (M 0 ∩ survivors M a).Nonempty) :
    ∃ z : ℕ → X, (∀ i, ∃ j ≥ i, z i ∈ K j ∩ pool c) ∧ ∀ i, SpecLE (z i) (z (i+1)) := by
  classical
  obtain ⟨b, ho, hs⟩ := combine c hc
  have choice (i j : ℕ) (x : X) : ∃ m : ℕ, ∃ s : Finset ℕ,
      x ∈ M i → SpecLE x (c m) ∧
        (x ∈ b j → K i \ b j ⊆ ⋃ l ∈ s, b l ∧ ∀ l ∈ s, x ∉ b l) := by
    by_cases hx : x ∈ M i
    · obtain ⟨m, hmx⟩ := (hm i x hx).1.2
      refine ⟨m, ?_⟩
      by_cases hj : x ∈ b j
      · have cover : K i \ b j ⊆ ⋃ l ∈ {l | x ∉ b l}, b l := by
          rintro z ⟨hz, hn⟩
          by_contra h
          apply hn
          have hzx : SpecLE z x := hs z x ⟨m, hmx⟩ fun l hz' ↦ by
            by_contra hx'
            exact h (mem_iUnion₂.mpr ⟨l, hx', hz'⟩)
          rw [(hm i x hx).2 z hz hzx]
          exact hj
        obtain ⟨s, hsub, hfin, hcov⟩ := ((hk i).diff (ho j)).elim_finite_subcover_image
          (fun l _ ↦ ho l) cover
        refine ⟨hfin.toFinset, fun _ ↦ ⟨hmx, fun _ ↦ ⟨?_, ?_⟩⟩⟩
        · simpa only [Set.Finite.mem_toFinset] using hcov
        · exact fun _ hl ↦ hsub (hfin.mem_toFinset.mp hl)
      exact ⟨∅, fun _ ↦ ⟨hmx, fun h ↦ (hj h).elim⟩⟩
    exact ⟨0, ∅, fun h ↦ (hx h).elim⟩
  choose m s hv using choice
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (ℕ × Bool × Finset ℕ)
  let cert i j x := e (m i j x, decide (x ∈ b j), s i j x)
  obtain ⟨k, f, hki, hf, hc'⟩ := fusion SpecLE M cert (survivors M) (survivors_antitone M)
    h0 (fun i _ _ _ h β hβ ↦ extend M h β hβ (i+1))
  have lim (i : ℕ) : ∃ z ∈ K (k i) ∩ pool c, ∀ j, z ∈ b j ↔ ∀ᶠ n in atTop, f n i ∈ b j := by
    have fixed (j) : ∃ x ∈ M (k i), ∀ᶠ n in atTop,
        m (k i) j (f n i) = m (k i) j x ∧ (f n i ∈ b j ↔ x ∈ b j) ∧
        s (k i) j (f n i) = s (k i) j x := by
      obtain ⟨_, h⟩ := hc' i j
      obtain ⟨n, hn, hn'⟩ := ((hf i).and h).exists
      refine ⟨f n i, hn.1, h.mono fun l hl ↦ ?_⟩
      simpa only [Prod.mk.injEq, decide_eq_decide] using he (hl.trans hn'.symm)
    obtain ⟨x, -, hfix⟩ := fixed 0
    let C := closure ({c (m (k i) 0 x)} : Set X)
    have hev : ∀ᶠ n in atTop, f n i ∈ K (k i) ∩ C := by
      filter_upwards [hf i, hfix] with n hn hh
      refine ⟨(hm _ _ hn.1).1.1, ?_⟩
      change SpecLE _ (c (m (k i) 0 x))
      rw [← hh.1]
      exact (hv _ 0 _ hn.1).1
    have comp : IsCompact (K (k i) ∩ C) := (hk (k i)).inter_right isClosed_closure
    obtain ⟨z, ⟨hz, hz'⟩, hcl⟩ := comp.exists_mapClusterPt_of_frequently hev.frequently
    have freq (j) (hj : z ∈ b j) : ∃ᶠ n in atTop, f n i ∈ b j :=
      mapClusterPt_iff_frequently.mp hcl _ ((ho j).mem_nhds hj)
    refine ⟨z, ⟨hz, _, hz'⟩, fun j ↦ ?_⟩
    obtain ⟨y, hy, hfix'⟩ := fixed j
    constructor
    · intro hj
      obtain ⟨_, h₁, h₂⟩ := ((freq j hj).and_eventually hfix').exists
      exact hfix'.mono fun _ hn ↦ hn.2.1.mpr (h₂.2.1.mp h₁)
    intro hj
    by_contra hn
    obtain ⟨_, h₁, h₂⟩ := (hj.and hfix').exists
    obtain ⟨hcov, -⟩ := (hv _ j _ hy).2 (h₂.2.1.mp h₁)
    obtain ⟨l, hl, hzl⟩ := mem_iUnion₂.mp (hcov ⟨hz, hn⟩)
    obtain ⟨n, hn', hfn, hm', hnj⟩ :=
      ((freq l hzl).and_eventually ((hf i).and (hfix'.and hj))).exists
    exact ((hv _ j _ hfn.1).2 hnj).2 l (hm'.2.2.symm ▸ hl) hn'
  choose z hz h using lim
  refine ⟨z, fun i ↦ ⟨_, hki i, hz i⟩, fun i ↦ hs _ _ (hz (i + 1)).2 fun j hj ↦
    (h (i + 1) j).mpr ?_⟩
  filter_upwards [hf i, (h i j).mp hj] with n hn hn'
  exact specLE_iff_forall_isOpen.mp hn.2 _ (ho j) hn'

variable [ScottTopologySpace X] [DSpace X] {A : Set X}

/-- Each layer only needs to contain one point whose principal ideal has
countable tests. The other points need no countability hypothesis. -/
theorem nested_intersection (ha : IsClosed A) (K : ℕ → Set X)
    (hk : ∀ i, IsCompact (K i)) (ht : ∀ i, K (i + 1) ⊆ interior (K i))
    (hn : ∀ i, ∃ x ∈ A ∩ K i, CountableTests x) :
    ∃ z ∈ A, ∀ i, z ∈ saturation (K i) := by
  have : T0Space X := DSpace.t0
  choose c hc htest using hn
  let M (i : ℕ) := {x ∈ K i ∩ pool c | ∀ y ∈ K i, SpecLE y x → y = x}
  have hm (i : ℕ) (x : X) (hx : x ∈ K i ∩ pool c) : ∃ y ∈ M i, SpecLE y x := by
    obtain ⟨y, hy, hxy, hmin⟩ := exists_minimal_below (hk i) hx.1
    obtain ⟨j, hj⟩ := hx.2
    exact ⟨y, ⟨⟨hy, j, hxy.trans hj⟩, hmin⟩, hxy⟩
  have hne (i : ℕ) : (M i).Nonempty := by
    obtain ⟨y, hy, -⟩ := hm i (c i) ⟨(hc i).2, i, specLE_refl _⟩
    exact ⟨y, hy⟩
  have h0 (α) := ranks c K M hk ht hne (fun _ _ h ↦ h.1) 0 hm α 0
  obtain ⟨z, hz, hs⟩ := limit_chain c htest K M hk (fun _ _ h ↦ h) h0
  have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (z i) (z j) := by
    induction hij with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hs _)
  have hd : DirectedOn SpecLE (range z) :=
    directedOn_range.mpr fun i j ↦
      ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
  obtain ⟨p, hp, hp'⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty z) hd
  have sub : range z ⊆ A := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨_, -, -, j, hj⟩ := hz i
    exact closure_minimal (singleton_subset_iff.mpr (hc j).1) ha hj
  have anti : Antitone K := antitone_nat_of_succ_le fun i ↦ (ht i).trans interior_subset
  refine ⟨p, closure_minimal sub ha hp', fun i ↦ ?_⟩
  obtain ⟨j, hij, hj⟩ := hz i
  exact mem_saturation_iff.mpr ⟨z i, anti hij hj.1, hp.1 _ (mem_range_self _)⟩

variable [LocallyCompactSpace X]

/-- In a closed irreducible set, relative density of the points with countable
tests suffices to intersect countably many relatively nonempty open sets. -/
theorem meets_opens (ha : IsClosed A) (hi : IsIrreducible A)
    (hg : ∀ V : Set X, IsOpen V → (A ∩ V).Nonempty → ∃ x ∈ A ∩ V, CountableTests x)
    (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i)) (hn : ∀ i, (A ∩ U i).Nonempty) :
    ∃ z ∈ A, ∀ i, z ∈ U i := by
  let T := {K : Set X // IsCompact K ∧ (A ∩ interior K).Nonempty}
  have shrink (V : Set X) (hv : IsOpen V) (hne : (A ∩ V).Nonempty) :
      ∃ K : T, K.val ⊆ V := by
    obtain ⟨x, hx, hxv⟩ := hne
    obtain ⟨K, hb, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ (hv.mem_nhds hxv)
    exact ⟨⟨K, hk, x, hx, mem_interior_iff_mem_nhds.mpr hb⟩, hs⟩
  obtain ⟨k, hk⟩ := shrink _ (hu 0) (hn 0)
  choose step hstep using fun (i : ℕ) (K : T) ↦
    shrink _ (isOpen_interior.inter (hu (i + 1)))
      (hi.isPreirreducible _ _ isOpen_interior (hu _) K.property.2 (hn _))
  let B : ℕ → T := Nat.rec k step
  let K (i : ℕ) := (B i).val
  have good (i : ℕ) : ∃ x ∈ A ∩ K i, CountableTests x := by
    obtain ⟨x, ⟨hx, hx'⟩, h⟩ := hg _ isOpen_interior (B i).property.2
    exact ⟨x, ⟨hx, interior_subset hx'⟩, h⟩
  obtain ⟨z, hz, h⟩ := nested_intersection ha K (fun i ↦ (B i).property.1)
    (fun i _ hy ↦ (hstep i (B i) hy).1) good
  refine ⟨z, hz, fun i ↦ h i _ ⟨hu i, ?_⟩⟩
  cases i with
  | zero => exact hk
  | succ i => exact fun _ hy ↦ (hstep i (B i) hy).2

/-- For first-countable locally compact Scott dcpos it suffices that
each irreducible closed set have a relatively dense set of points with
countable tests on their individual principal ideals. -/
theorem soberSpace [FirstCountableTopology X]
    (hg : ∀ A : Set X, IsClosed A → IsIrreducible A →
      ∀ V : Set X, IsOpen V → (A ∩ V).Nonempty → ∃ x ∈ A ∩ V, CountableTests x) :
    SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    have hd : DirectedOn SpecLE A := by
      intro x hx y hy
      obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
      obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
      have hop (n : ℕ) : IsOpen (interior (U n) ∩ interior (V n)) :=
        isOpen_interior.inter isOpen_interior
      obtain ⟨p, hp, h⟩ := meets_opens ha hi (hg A ha hi) _ hop fun n ↦
        hi.isPreirreducible _ _ isOpen_interior isOpen_interior
          ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hu.mem n)⟩
          ⟨y, hy, mem_interior_iff_mem_nhds.mpr (hv.mem n)⟩
      refine ⟨p, hp, specLE_iff_forall_isOpen.mpr ?_, specLE_iff_forall_isOpen.mpr ?_⟩
      · intro W ho hw
        obtain ⟨n, -, hs⟩ := hu.toHasBasis.mem_iff.mp (ho.mem_nhds hw)
        exact hs (interior_subset (h n).1)
      · intro W ho hw
        obtain ⟨n, -, hs⟩ := hv.toHasBasis.mem_iff.mp (ho.mem_nhds hw)
        exact hs (interior_subset (h n).2)
    obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure A hi.nonempty hd
    exact ⟨z, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (ha.closure_subset hm)) ha)
      (fun x hx ↦ hz.1 x hx)⟩

/-- Second countability of point closures suffices, even without a
countable base for the whole space. -/
theorem soberSpace_of_pointClosures [FirstCountableTopology X]
    (h : ∀ x : X, SecondCountableTopology (closure ({x} : Set X))) : SoberSpace X :=
  soberSpace fun _ _ _ _ _ ⟨x, hx⟩ ↦ ⟨x, hx, @countableTests_of_secondCountable X _ x (h x)⟩

end TopologyByExample.ScottIdeals
