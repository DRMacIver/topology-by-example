/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LocalHeights.Height
import TopologyByExample.Theorems.TinyBundle009
import Mathlib.Tactic

/-!
# Rows at the added point

Any family of rows accumulating at the added point is countable if
every finite selection from each row gives, in union, a set avoiding
the added point in its closure. This excludes an uncountable closed
sequential fan. It also restricts locally finite families in domains of
closed maps to our space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.OpenProblems.Resolved.LocalHeights

open Space Opit2Ch01To17

variable {D : Type} [TopologicalSpace D]

/-- A countable family capturing vertical sequences inside neighbourhoods. -/
def Catches (Q : Set (Set (Space D))) : Prop :=
  ∀ U : Set (Space D), IsOpen U → top ∈ U → ∀ a : D,
    ∃ A ∈ Q, A ⊆ U ∧ ∃ k, dot a k ∈ A

theorem of_cs {P : Set (Set (Space D))} (hp : IsCsStarNetwork P)
    (hc : ∀ x, {U ∈ P | x ∈ U}.Countable) :
    ∃ Q : Set (Set (Space D)), Q.Countable ∧ Catches Q := by
  refine ⟨_, hc top, ?_⟩
  intro U hu ht a
  obtain ⟨A, ha, hx, hs, hi⟩ := hp _ _ U (vertical a) hu ht
  exact ⟨A, ⟨ha, hx⟩, hs, hi.nonempty⟩

variable [FirstCountableTopology D] [LindelofSpace D]

private theorem small_rows {I : Type} (A : I → Set (Space D))
    (ha : ∀ i, top ∈ closure (A i))
    (hs : ∀ F : I → Set (Space D), (∀ i, (F i).Finite ∧ F i ⊆ A i) →
      top ∉ closure (⋃ i, F i)) : Countable I := by
  classical
  have htt (i : I) : top ∉ A i := by
    intro h
    let F (j : I) := {top} ∩ A j
    exact hs F (fun j ↦ ⟨(finite_singleton _).inter_of_left _, inter_subset_right⟩)
      (subset_closure (mem_iUnion.mpr ⟨i, rfl, h⟩))
  have pick (x : D) : ∃ V : Set D, IsOpen V ∧ x ∈ V ∧
      ∃ n, {i | (strip V n ∩ A i).Nonempty}.Finite := by
    by_contra! h
    obtain ⟨W, hw⟩ := (𝓝 x).exists_antitone_basis
    let J (n : ℕ) := {i | (strip (W n) n ∩ A i).Nonempty}
    have hj (n : ℕ) : (J n).Infinite := by
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (hw.mem n)
      apply (h V ho hx n).mono
      rintro i ⟨_, ⟨a, ha', m, hm, rfl⟩, hi⟩
      exact ⟨_, dot_strip.mpr ⟨hv ha', hm⟩, hi⟩
    obtain ⟨u, hu, hr⟩ := exists_seq_of_forall_finset_exists
      (fun p : ℕ × I ↦ p.2 ∈ J p.1) (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2) (by
        intro S _
        obtain ⟨n, hn⟩ := (S.finite_toSet.image Prod.fst).bddAbove
        obtain ⟨i, hi, hi'⟩ := (hj (n+1)).exists_notMem_finite (S.finite_toSet.image Prod.snd)
        exact ⟨(n+1, i), hi, fun p hp ↦ ⟨Nat.lt_succ_of_le (hn (mem_image_of_mem _ hp)),
          fun he ↦ hi' ⟨p, hp, he⟩⟩⟩)
    have hinj : Injective fun j ↦ (u j).2 := by
      intro i j h'
      rcases lt_trichotomy i j with hl | he | hl
      · exact ((hr i j hl).2 h').elim
      · exact he
      exact ((hr j i hl).2 h'.symm).elim
    have hm : StrictMono fun j ↦ (u j).1 := fun i j hij ↦ (hr i j hij).1
    have ex (j : ℕ) : ∃ b ∈ W (u j).1, ∃ k ≥ (u j).1, dot b k ∈ A (u j).2 := by
      obtain ⟨_, ⟨b, hb, k, hk, rfl⟩, hi⟩ := hu j
      exact ⟨b, hb, k, hk, hi⟩
    choose b hb k hk hk' using ex
    have ht : Tendsto b atTop (𝓝 x) := by
      refine tendsto_def.mpr fun V hv ↦ ?_
      obtain ⟨n, hn⟩ := hw.mem_iff.mp hv
      exact (eventually_ge_atTop n).mono fun i hi ↦ hn
        (hw.antitone (hi.trans (hm.id_le i)) (hb i))
    let s (i : ℕ) := dot (b i) (k i)
    let F (i : I) := s '' ((fun j ↦ (u j).2) ⁻¹' {i})
    have hf (i : I) : (F i).Finite ∧ F i ⊆ A i := by
      refine ⟨((finite_singleton i).preimage hinj.injOn).image _, ?_⟩
      rintro _ ⟨j, hj, rfl⟩
      exact (show (u j).2 = i from hj) ▸ hk' j
    exact hs F hf (mem_closure_of_tendsto (tendsto_top ht fun i ↦ (hm.id_le i).trans (hk i))
      (Eventually.of_forall fun j ↦ mem_iUnion.mpr ⟨(u j).2, j, rfl, rfl⟩))
  choose V hv hx n hn using pick
  obtain ⟨S, hs', hc⟩ := isLindelof_univ.elim_countable_subcover V hv
    (fun a _ ↦ mem_iUnion.mpr ⟨a, hx a⟩)
  let U := insert top (⋃ a ∈ S, strip (V a) (n a))
  have ho : IsOpen U := open_iff.mpr fun _ b ↦ by
    obtain ⟨a, ha', hab⟩ := mem_iUnion₂.mp (hc (mem_univ b))
    exact ⟨_, hv a, hab, n a, fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨a, ha', h⟩)⟩
  apply countable_univ_iff.mp
  apply (hs'.biUnion fun a _ ↦ (hn a).countable).mono
  intro i _
  obtain ⟨y, hy, hi⟩ := mem_closure_iff.mp (ha i) U ho (Or.inl rfl)
  obtain ⟨a, ha', hya⟩ := mem_iUnion₂.mp (hy.resolve_left fun h ↦ htt i (h ▸ hi))
  exact mem_iUnion₂.mpr ⟨a, ha', y, hya, hi⟩

/-- There is no closed copy of a sequential fan on uncountably many rows. -/
theorem no_fan {I : Type} [Uncountable I] :
    ¬ ∃ e : Option (I × ℕ) → Space D,
      @IsClosedEmbedding (Option (I × ℕ)) (Space D) (seqFanTopology I) _ e := by
  classical
  let : TopologicalSpace (Option (I × ℕ)) := seqFanTopology I
  rintro ⟨e, he⟩
  let r (i : I) (n : ℕ) := some (i, n)
  have ht (i : I) : Tendsto (r i) atTop (𝓝 none) := by
    apply tendsto_nhds_generateFrom_iff.mpr
    rintro U (⟨q, rfl⟩ | ⟨m, rfl⟩) h
    · cases h
    · filter_upwards [eventually_ge_atTop (m i)] with n hn
      exact Or.inr ⟨i, n, hn, rfl⟩
  have ha (i : I) : e none ∈ closure (range (e ∘ r i)) :=
    mem_closure_of_tendsto (he.continuous.continuousAt.tendsto.comp (ht i))
      (Eventually.of_forall fun _ ↦ mem_range_self _)
  have et : e none = top := by
    obtain ⟨i⟩ := (inferInstance : Nonempty I)
    cases hh : e none with
    | top => rfl
    | dot b k =>
      obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff.mp (ha i) _ (open_dot b k) hh
      have he' := he.injective ((show e (r i n) = dot b k from hy).trans hh.symm)
      cases he'
  have hI : Countable I := by
    apply small_rows (D := D) (fun i ↦ range (e ∘ r i))
    · exact fun i ↦ et ▸ ha i
    intro F hf
    have hi (i : I) : Injective (e ∘ r i) := he.injective.comp fun _ _ h ↦
      (Prod.mk.inj (Option.some.inj h)).2
    choose b hb using fun i ↦ ((hf i).1.preimage (hi i).injOn).bddAbove
    let U : Set (Option (I × ℕ)) :=
      {none} ∪ {x | ∃ i n, b i + 1 ≤ n ∧ x = some (i, n)}
    have ho : IsOpen U := isOpen_generateFrom_of_mem (Or.inr ⟨fun i ↦ b i + 1, rfl⟩)
    have hs : ⋃ i, F i ⊆ e '' Uᶜ := by
      refine iUnion_subset fun i y hy ↦ ?_
      obtain ⟨n, rfl⟩ := (hf i).2 hy
      refine ⟨r i n, ?_, rfl⟩
      rintro (h | ⟨j, m, hm, he'⟩)
      · cases h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he')
      exact Nat.not_lt.mpr (hb i hy) hm
    intro h
    obtain ⟨v, hv, he'⟩ := closure_minimal hs (he.isClosedMap _ ho.isClosed_compl) h
    exact hv (Or.inl (he.injective (he'.trans et.symm)))
  exact not_countable hI

omit [TopologicalSpace D] [FirstCountableTopology D] [LindelofSpace D] in
private theorem finite_lift {M : Type} {f : M → Space D} {U : Set M} {F : Set (Space D)}
    (h : F.Finite) (hs : F ⊆ f '' U) :
    ∃ L : Set M, L.Finite ∧ L ⊆ U ∧ f '' L = F := by
  classical
  choose g hg he using fun z : F ↦ hs z.prop
  have := h.to_subtype
  refine ⟨range g, finite_range g, range_subset_iff.mpr hg, ?_⟩
  rw [← range_comp]
  exact (congrArg range (show f ∘ g = Subtype.val from funext he)).trans Subtype.range_val

/-- A closed presentation by a metrizable space would give countably many
tests for the vertical sequences. -/
theorem of_closed {M : Type} [TopologicalSpace M] [MetrizableSpace M]
    (f : M → Space D) (hf : Continuous f) (hcl : IsClosedMap f) (hs : Surjective f) :
    ∃ Q : Set (Set (Space D)), Q.Countable ∧ Catches Q := by
  classical
  have : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_metrizableSpace
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteBase.exists_basis (X := M)
  let R (n : ℕ) := {V ∈ B n | top ∈ closure (f '' V \ {top})}
  have hc (n : ℕ) : (R n).Countable := by
    apply countable_coe_iff.mp
    apply small_rows (D := D) (fun i : R n ↦ f '' i.val \ {top}) (fun i ↦ i.prop.2)
    intro F hF
    choose L hf' hsub he using fun i ↦ finite_lift (hF i).1 ((hF i).2.trans sdiff_subset)
    have hi : Injective (fun i : R n ↦ (⟨i.val, i.prop.1⟩ : B n)) :=
      fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : B n → Set M) h)
    have hlf : LocallyFinite L := ((hl n).comp_injective hi).subset hsub
    have hclosed : IsClosed (⋃ i, F i) := by
      have h := hcl _ (hlf.isClosed_iUnion fun i ↦ (hf' i).isClosed)
      simpa only [image_iUnion, he] using h
    intro ht
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hclosed.closure_subset ht)
    exact ((hF i).2 hi).2 rfl
  refine ⟨Set.image f '' (⋃ n, R n), (countable_iUnion hc).image _, ?_⟩
  intro U hu hU a
  let E := f ⁻¹' range (dot a)
  have htop : top ∈ closure (range (dot a)) :=
    mem_closure_of_tendsto (vertical a) (Eventually.of_forall fun _ ↦ mem_range_self _)
  have hcov : range (dot a) ⊆ f '' closure E := by
    exact (image_preimage_eq _ hs).ge.trans (image_mono subset_closure)
  obtain ⟨x, hx, he⟩ := closure_minimal hcov (hcl _ isClosed_closure) htop
  obtain ⟨V, hv, hxv, hs'⟩ := hb.exists_subset_of_mem_open
    (show x ∈ f ⁻¹' U from mem_preimage.mpr (he.symm ▸ hU)) (hu.preimage hf)
  have ho := hb.isOpen hv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have hmem : top ∈ closure (f '' V \ {top}) := by
    refine mem_closure_iff.mpr fun A ha ht ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, k, hk⟩ := mem_closure_iff.mp hx _ (ho.inter (ha.preimage hf))
      ⟨hxv, mem_preimage.mpr (he.symm ▸ ht)⟩
    exact ⟨f y, hy', ⟨y, hy, rfl⟩, fun he' ↦ by cases hk.trans (show f y = top from he')⟩
  obtain ⟨y, hy, k, hk⟩ := mem_closure_iff.mp hx V ho hxv
  exact ⟨_, mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hn, hmem⟩), image_subset_iff.mpr hs',
    k, y, hy, hk.symm⟩

end TopologyByExample.OpenProblems.Resolved.LocalHeights
