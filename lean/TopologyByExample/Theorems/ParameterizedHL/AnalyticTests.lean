/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.Diagonal
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Simultaneous avoidance of open splitting tests

Stabilise the availability of splitting parameters in each basic open set.
If any remain, a category argument produces an infinite set every infinite
subset of which is split. Otherwise the unsplit set can be kept positive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter Topology TopologicalSpace

variable {I : Set (Set ℕ)} {S : Set ℕ} {X : Type*}

/-- Both tests succeed infinitely often for a single parameter. -/
def SplitBy (G : Bool → ℕ → Set X) (x : X) (S : Set ℕ) : Prop :=
  ∀ b, {n ∈ S | x ∈ G b n}.Infinite

variable {G : Bool → ℕ → Set X}

private theorem SplitBy.lift {x : X} {T : Set ℕ} (h : SplitBy G x S)
    (hf : (S \ T).Finite) : SplitBy G x T := by
  intro b
  apply ((h b).sdiff hf).mono
  rintro n ⟨⟨hn, hx⟩, he⟩
  exact ⟨by_contra fun h' ↦ he ⟨hn, h'⟩, hx⟩

private theorem SplitBy.mono {x : X} {T : Set ℕ} (h : SplitBy G x S)
    (hs : S ⊆ T) : SplitBy G x T := by
  intro b
  apply (h b).mono
  exact fun _ hx ↦ ⟨hs hx.1, hx.2⟩

private theorem stabilize (h : DiagonalIdeal I) (hs : S ∉ I) (G : Bool → ℕ → Set X)
    (U : ℕ → Set X) : ∃ R ⊆ S, R ∉ I ∧ ∀ i, (∃ x ∈ U i, SplitBy G x R) →
      ∀ T ⊆ R, T ∉ I → ∃ x ∈ U i, SplitBy G x T := by
  classical
  let Pos := {T : Set ℕ // T ∉ I}
  let ok (i : ℕ) (T : Set ℕ) := ∃ x ∈ U i, SplitBy G x T
  have step (i : ℕ) (T : Pos) :
      ∃ V : Pos, V.val ⊆ T.val ∧ (ok i V.val → ∀ W : Pos, W.val ⊆ T.val → ok i W.val) := by
    by_cases hh : ∀ W : Pos, W.val ⊆ T.val → ok i W.val
    · exact ⟨T, Subset.rfl, fun _ ↦ hh⟩
    push Not at hh
    obtain ⟨W, hw, hn⟩ := hh
    exact ⟨W, hw, fun e ↦ (hn e).elim⟩
  choose pick hp hh using step
  let r : ℕ → Pos := Nat.rec ⟨S, hs⟩ pick
  have hm : Antitone fun n ↦ (r n).val := antitone_nat_of_succ_le fun n ↦ hp n (r n)
  obtain ⟨R, hr, hd, ht⟩ := h.diagonal _ hm (fun n ↦ (r n).property)
  have hi : R.Infinite := fun hf ↦ hr (h.finite _ hf)
  have exc (i : ℕ) : (R \ (r i).val).Finite := by
    obtain ⟨m, hx, hl⟩ := hi.exists_gt i
    refine (finite_Iic m).subset ?_
    rintro k ⟨hk, he⟩
    exact le_of_not_gt fun hmk ↦ he (hm (hl.le.trans (Nat.le_succ _)) (ht m hx k hk hmk))
  refine ⟨R, hd, hr, ?_⟩
  rintro i ⟨x, hx, he⟩ T htr htp
  have hp' : T ∩ (r i).val ∉ I := by
    intro hc
    apply htp
    refine h.lower ?_ (h.union hc (h.finite _ (exc i)))
    intro n hn
    exact (em (n ∈ (r i).val)).imp (And.intro hn) (And.intro (htr hn))
  obtain ⟨y, hy, hyt⟩ := hh i (r i) ⟨x, hx, he.lift (exc (i + 1))⟩
    ⟨_, hp'⟩ inter_subset_right
  exact ⟨y, hy, hyt.mono inter_subset_left⟩

section

variable [TopologicalSpace X] [PolishSpace X]

private theorem dense_splitters (G : Bool → ℕ → Set X) (ho : ∀ b n, IsOpen (G b n))
    (Z : Set X) (hz : Z.Nonempty) (T : Set ℕ)
    (h : ∀ V : Set X, IsOpen V → (V ∩ Z).Nonempty →
      ∀ b m, ∃ n ∈ T, m < n ∧ (V ∩ Z ∩ G b n).Nonempty) :
    ∃ x, SplitBy G x T := by
  let C := closure Z
  have : PolishSpace C := isClosed_closure.polishSpace
  have : Nonempty C := hz.closure.to_subtype
  let D (i : Bool × ℕ) : Set C :=
    ⋃ n ∈ {k ∈ T | i.2 < k}, Subtype.val ⁻¹' G i.1 n
  have hd (i) : IsOpen (D i) :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (ho _ n).preimage continuous_subtypeVal
  have hdn (i) : Dense (D i) := by
    apply dense_iff_inter_open.mpr
    rintro U hu ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    have hz' := mem_closure_iff.mp x.property V hv hx
    obtain ⟨n, hn, hmn, y, ⟨hy, hyz⟩, hyg⟩ := h V hv hz' i.1 i.2
    exact ⟨⟨y, subset_closure hyz⟩, hy, mem_biUnion (show n ∈ {k ∈ T | i.2 < k} from
      ⟨hn, hmn⟩) hyg⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hd hdn).nonempty
  refine ⟨x.val, fun b ↦ infinite_of_forall_exists_gt fun m ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (mem_iInter.mp hx (b, m))
  obtain ⟨⟨hnt, hmn⟩, hg⟩ := mem_iUnion.mp hn
  exact ⟨n, ⟨hnt, hg⟩, hmn⟩

/-- If every infinite subset of the reservoir has an infinite subset unsplit
by all the open tests, there is a positive subset unsplit by all of them. -/
theorem DiagonalIdeal.unsplit (h : DiagonalIdeal I) (hs : S ∉ I)
    (G : Bool → ℕ → Set X) (ho : ∀ b n, IsOpen (G b n))
    (hn : ∀ Y ⊆ S, Y.Infinite → ∃ T ⊆ Y, T.Infinite ∧ ∀ x, ¬ SplitBy G x T) :
    ∃ R ⊆ S, R ∉ I ∧ ∀ x, ¬ SplitBy G x R := by
  classical
  by_cases he : Nonempty X
  case neg => exact ⟨S, Subset.rfl, hs, fun x ↦ (he ⟨x⟩).elim⟩
  have hb := isBasis_countableBasis X
  have hne : (countableBasis X).Nonempty := by
    obtain ⟨V, hv, _⟩ := hb.exists_subset_of_mem_open (mem_univ he.some) isOpen_univ
    exact ⟨V, hv⟩
  obtain ⟨U, hu⟩ := (countable_countableBasis X).exists_eq_range hne
  obtain ⟨R, hr, hp, hstab⟩ := stabilize h hs G U
  refine ⟨R, hr, hp, ?_⟩
  intro z hzz
  let Z := {x | SplitBy G x R}
  obtain ⟨F, hf, hR, hpos⟩ := h.support hp
  let E (i : ℕ) (b : Bool) := {n | (U i ∩ Z).Nonempty → (U i ∩ Z ∩ G b n).Nonempty}
  have large (i b) : E i b ∈ F := by
    by_contra hh
    have ht := hpos _ (inter_mem hR (Ultrafilter.compl_mem_iff_notMem.mpr hh))
    have hne' : (U i ∩ Z).Nonempty := by
      by_contra he'
      exact hh (mem_of_superset univ_mem fun _ _ h' ↦ (he' h').elim)
    obtain ⟨x, hx, hs'⟩ := hstab i hne' _ inter_subset_left ht
    obtain ⟨n, ⟨_, hn'⟩, hnx⟩ := (hs' b).nonempty
    exact hn' fun _ ↦ ⟨x, ⟨hx, hs'.mono inter_subset_left⟩, hnx⟩
  have pick (m : ℕ) : ∃ n ∈ R, m < n ∧ ∀ i ≤ m, ∀ b, n ∈ E i b := by
    have htail : Ici (m + 1) ∈ F :=
      hf (by rw [mem_cofinite, compl_Ici]; exact finite_Iio _)
    have hall : (⋂ i ∈ Iic m, ⋂ b, E i b) ∈ F :=
      (biInter_mem (finite_Iic _)).mpr fun i _ ↦ iInter_mem.mpr (large i)
    obtain ⟨n, ⟨hr', ht⟩, hn'⟩ := Filter.nonempty_of_mem (inter_mem (inter_mem hR htail) hall)
    exact ⟨n, hr', ht, fun i hi ↦ mem_iInter.mp (mem_iInter₂.mp hn' i hi)⟩
  choose f hfr hlt hg using pick
  have hi : (range f).Infinite := infinite_of_forall_exists_gt fun i ↦
    ⟨_, mem_range_self i, hlt i⟩
  obtain ⟨T, ht, hti, hnot⟩ := hn (range f) (range_subset_iff.mpr fun i ↦ hr (hfr i)) hi
  apply not_exists.mpr hnot
  refine dense_splitters G ho Z ⟨z, hzz⟩ T ?_
  rintro V hv ⟨x, hx, hzx⟩ b m
  obtain ⟨W, hw, hxw, hwv⟩ := hb.exists_subset_of_mem_open hx hv
  rw [hu] at hw
  obtain ⟨i, rfl⟩ := hw
  obtain ⟨n, hn', hne'⟩ := hti.exists_notMem_finite
    ((finite_Iic m).union ((finite_Iio i).image f))
  obtain ⟨j, rfl⟩ := ht hn'
  have hij : i ≤ j := le_of_not_gt fun hl ↦ hne' (.inr (mem_image_of_mem f hl))
  obtain ⟨y, ⟨hy, hyz⟩, hyg⟩ := hg j i hij b ⟨x, hxw, hzx⟩
  exact ⟨f j, hn', lt_of_not_ge (fun hl ↦ hne' (.inl hl)), y, ⟨hwv hy, hyz⟩, hyg⟩

end

open MeasureTheory

variable {K : Type*} [TopologicalSpace K]

private abbrev Params (Y : Type*) := Y × ℕ × ℕ

private def tests (f : X → ℕ → K) (U : ℕ → Set K)
    (b : Bool) (n : ℕ) : Set (Params X) :=
  {p | closure (U p.2.1) ⊆ U p.2.2 ∧
    f p.1 n ∈ (if b then U p.2.1 else (closure (U p.2.2))ᶜ)}

private theorem open_tests [TopologicalSpace X] {f : X → ℕ → K} {U : ℕ → Set K}
    (hf : Continuous f) (hu : ∀ i, IsOpen (U i)) (b : Bool) (n : ℕ) :
    IsOpen (tests f U b n) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro p ⟨hs, hx⟩
  let V := if b then U p.2.1 else (closure (U p.2.2))ᶜ
  have hv : IsOpen V := by
    unfold V
    split
    · exact hu _
    · exact isClosed_closure.isOpen_compl
  have he : (fun x ↦ f x n) ⁻¹' V ∈ 𝓝 p.1 :=
    (hv.preimage ((continuous_apply n).comp hf)).mem_nhds hx
  apply mem_of_superset (prod_mem_nhds he ((isOpen_discrete {p.2}).mem_nhds (mem_singleton _)))
  rintro ⟨x, i⟩ ⟨h, hi⟩
  change i = p.2 at hi
  subst i
  exact ⟨hs, h⟩

private theorem in_closure {u : ℕ → K} {v : K} {a : ℕ → ℕ} {W : Set K}
    (ht : Tendsto (u ∘ a) atTop (𝓝 v)) (hi : {n ∈ range a | u n ∈ W}.Infinite) :
    v ∈ closure W := by
  apply mem_closure_iff.mpr
  intro V hv hx
  obtain ⟨m, hm⟩ := eventually_atTop.1 (ht.eventually (hv.mem_nhds hx))
  obtain ⟨_, ⟨⟨j, rfl⟩, hj⟩, hn⟩ := hi.exists_notMem_finite ((finite_Iio m).image a)
  exact ⟨u (a j), hm j (le_of_not_gt fun hl ↦ hn (mem_image_of_mem _ hl)), hj⟩

private theorem not_split {f : X → ℕ → K} {U : ℕ → Set K}
    (hu : ∀ i, IsOpen (U i)) {a : ℕ → ℕ} {p : Params X} {v : K}
    (ht : Tendsto (f p.1 ∘ a) atTop (𝓝 v)) : ¬ SplitBy (tests f U) p (range a) := by
  intro h
  obtain ⟨_, _, hsub, _⟩ := (h true).nonempty
  have hv : v ∈ closure (U p.2.1) := by
    apply in_closure ht
    apply (h true).mono
    exact fun _ hx ↦ ⟨hx.1, hx.2.2⟩
  have hv' : v ∈ closure (closure (U p.2.2))ᶜ := by
    apply in_closure ht
    apply (h false).mono
    exact fun _ hx ↦ ⟨hx.1, hx.2.2⟩
  obtain ⟨_, hy, hn⟩ := mem_closure_iff.mp hv' _ (hu _) (hsub hv)
  exact hn (subset_closure hy)

variable [SecondCountableTopology K] [RegularSpace K]

/-- For an analytic family of sequences in a second-countable regular space,
assume every infinite set of indices from the reservoir has a common
convergent subsequence. Then a positive set of indices works for every
sequence in the family at once. -/
theorem DiagonalIdeal.analytic_convergence (h : DiagonalIdeal I) (hs : S ∉ I)
    {E : Set (ℕ → K)} (he : AnalyticSet E)
    (hc : ∀ Y ⊆ S, Y.Infinite → ∃ a : ℕ → ℕ, StrictMono a ∧ range a ⊆ Y ∧
      ∀ u ∈ E, ∃ v, Tendsto (u ∘ a) atTop (𝓝 v)) :
    ∃ R ⊆ S, R ∉ I ∧ ∀ u ∈ E, ∃ v, Tendsto u (atTop ⊓ 𝓟 R) (𝓝 v) := by
  classical
  obtain ⟨Y, _, _, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp he
  rcases isEmpty_or_nonempty Y with h' | h'
  · exact ⟨S, Subset.rfl, hs, by rintro _ ⟨x, _⟩; exact isEmptyElim x⟩
  have hb := isBasis_countableBasis K
  have hne : (countableBasis K).Nonempty := by
    obtain ⟨V, hv, _⟩ := hb.exists_subset_of_mem_open (mem_univ (f h'.some 0)) isOpen_univ
    exact ⟨V, hv⟩
  obtain ⟨U, hu⟩ := (countable_countableBasis K).exists_eq_range hne
  rw [hu] at hb
  have ho (i) : IsOpen (U i) := hb.isOpen (mem_range_self _)
  have avoid (Y : Set ℕ) (hy : Y ⊆ S) (hi : Y.Infinite) :
      ∃ T ⊆ Y, T.Infinite ∧ ∀ p, ¬ SplitBy (tests f U) p T := by
    obtain ⟨a, ha, hr, ht⟩ := hc Y hy hi
    refine ⟨range a, hr, infinite_range_of_injective ha.injective, fun p ↦ ?_⟩
    obtain ⟨v, hv⟩ := ht _ (mem_range_self p.1)
    exact not_split ho hv
  obtain ⟨R, hr, hp, hn⟩ := h.unsplit hs (tests f U) (open_tests hf ho) avoid
  obtain ⟨a, ha, har, ht⟩ := hc R hr (fun h' ↦ hp (h.finite _ h'))
  refine ⟨R, hr, hp, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨v, hv⟩ := ht _ (mem_range_self x)
  refine ⟨v, tendsto_def.mpr ?_⟩
  intro W hw
  obtain ⟨_, ⟨j, rfl⟩, hj, hjw⟩ := hb.exists_closure_subset hw
  obtain ⟨_, ⟨i, rfl⟩, hi, hij⟩ := hb.exists_closure_subset ((ho j).mem_nhds hj)
  apply mem_inf_principal.mpr
  by_contra hbad
  apply hn (x, i, j)
  intro b
  cases b with
  | false =>
    have hfreq := Nat.frequently_atTop_iff_infinite.mp (not_eventually.mp hbad)
    apply hfreq.mono
    intro n hn'
    have h' : ¬ (n ∈ R → f x n ∈ W) := hn'
    push Not at h'
    exact ⟨h'.1, hij, fun h'' ↦ h'.2 (hjw h'')⟩
  | true =>
    apply infinite_of_forall_exists_gt
    intro N
    obtain ⟨m, hm, hnm⟩ := ((hv.eventually ((ho i).mem_nhds hi)).and
      (ha.tendsto_atTop.eventually (eventually_gt_atTop N))).exists
    exact ⟨a m, ⟨har (mem_range_self m), hij, hm⟩, hnm⟩

end TopologyByExample.ParameterizedHL
