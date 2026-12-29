/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Patterns
import Mathlib.Analysis.Real.Cardinality

/-!
# Diamond and the reflection of test covers

Select countably many tests realizing a dense set of positions for each
pattern. The labels of any sufficiently late tuple avoid the boundary of
the closure of this set. Guess the cover at a stage closed under the bounds
for all old patterns and the earlier commitments. Then a function missing
the predicted tests would have to miss all tests of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

open OrdinalCombinatorics

variable {L : Labels} {n : ℕ}

section Card

open Cardinal

public theorem coord_card : #Coord ≤ 𝔠 := by
  simp [Coord, Z, C, mk_prod, mk_real]

private theorem code_exists (hd : Diamond) : Nonempty (Test ↪ I) := by
  classical
  rw [← Cardinal.le_def, show #I = ℵ₁ by simp [I], ← hd.continuum_hypothesis]
  refine (mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le aleph0_le_continuum ?_))
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le aleph0_le_continuum coord_card (mk_le_aleph0.trans aleph0_le_continuum)

end Card

private def BoundedAt (a : I) (q : Pattern n) :=
  ∀ j V B, (Sum.inl (j, V), B) ∈ q → j ≤ a

private theorem patterns_countable (a : I) (n : ℕ) :
    {q : Pattern n | BoundedAt a q}.Countable := by
  have ha : (Iic a).Countable := (show (Iio a).Countable from countable_coe_iff.mp
    inferInstance).insert a |>.mono fun j hj ↦
      (show j ≤ a from hj).eq_or_lt.elim (fun h ↦ Or.inl h) Or.inr
  let E : Set (Place n) := (Sum.inl '' (Iic a ×ˢ univ)) ∪ range Sum.inr
  have he : E.Countable := ((ha.prod countable_univ).image _).union (countable_range _)
  have hp := (countable_ofPred_finite_subset (he.prod (countable_univ (α := Box))))
    |>.preimage_of_injOn
      (f := fun q : Pattern n ↦ (q : Set (Place n × Box))) Finset.coe_injective.injOn
  refine hp.mono ?_
  intro q hq
  refine ⟨q.finite_toSet, ?_⟩
  rintro ⟨⟨j, V⟩ | c, B⟩ h
  · exact ⟨Or.inl ⟨_, ⟨hq _ _ _ h, trivial⟩, rfl⟩, trivial⟩
  exact ⟨Or.inr (mem_range_self _), trivial⟩

private noncomputable local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem old_bound {i : I} (hi : ⊥ < i) {q : Pattern n} (ho : Old i q) :
    ∃ a < i, BoundedAt a q := by
  let tag : Place n × Box → I
    | (.inl (j, _), _) => j
    | _ => ⊥
  refine ⟨q.sup tag, (Finset.sup_lt_iff hi).mpr ?_, fun j V B h ↦ Finset.le_sup (f := tag) h⟩
  rintro ⟨⟨j, V⟩ | c, B⟩ h
  · exact ho _ _ _ h
  exact hi

private theorem test_bound (L : Labels) (c : Test ↪ I) (T : Test) :
    ∃ a : I, ∀ i, a < i → c T < i ∧ Early L i T := by
  let E := L.r ⁻¹' ((fun x : Coord × Box ↦ x.1.1) '' (T : Set _))
  have he : E.Finite := (T.finite_toSet.image _).preimage L.inj.injOn
  obtain ⟨a, ha⟩ := exists_bound_of_countable (he.countable.insert (c T))
  exact ⟨a, fun i h ↦ ⟨lt_trans (ha (mem_insert _ _)) h, fun x hx j he ↦
    lt_trans (ha (mem_insert_of_mem _ ⟨x, hx, he.symm⟩)) h⟩⟩

private def Positions (L : Labels) (q : Pattern n) (A : Set Test) :=
  {z : Fin n → Z | ∃ T ∈ A, Fits L q z T}

private def Reflects (L : Labels) (i : I) (q : Pattern n) (A B : Set Test) :=
  ∀ b : Fin n → I, Injective b → (∀ k, i ≤ b k) → L.r ∘ b ∈ Positions L q A →
    L.r ∘ b ∈ interior (closure (Positions L q {T ∈ B | Early L i T}))

private theorem threshold (L : Labels) (c : Test ↪ I) (A : Set Test) (q : Pattern n) :
    ∃ a : I, ∀ i, a < i → Reflects L i q A (c ⁻¹' (c '' A ∩ Iio i)) := by
  classical
  let P := Positions L q A
  obtain ⟨S, hs, hsP, hps⟩ := exists_countable_dense_subset P
  choose t ht hf using fun y : S ↦
    (show ∃ T ∈ A, Fits L q y.val T from hsP y.property)
  choose k hk using fun y ↦ test_bound L c (t y)
  have hd : Dense (frontier (closure P))ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, interior_frontier isClosed_closure, compl_empty]
  obtain ⟨v, hv⟩ := L.tail n _ isClosed_frontier.isOpen_compl hd
  have := hs.to_subtype
  obtain ⟨a, ha⟩ := exists_bound_of_countable ((countable_range k).insert v)
  refine ⟨a, fun i hi b hb hj hpb ↦ ?_⟩
  have hf' := hv b hb (fun j ↦ le_trans
    (le_of_lt (lt_trans (ha (mem_insert _ _)) hi)) (hj j))
  have hmem : L.r ∘ b ∈ interior (closure P) :=
    of_not_not fun hn ↦ hf' ⟨subset_closure (subset_closure hpb), hn⟩
  refine interior_mono (closure_minimal (hps.trans (closure_mono ?_)) isClosed_closure) hmem
  intro y hy
  let z : S := ⟨y, hy⟩
  obtain ⟨htc, he⟩ := hk z i (lt_trans (ha (mem_insert_of_mem _ (mem_range_self z))) hi)
  exact ⟨t z, ⟨⟨mem_image_of_mem _ (ht z), htc⟩, he⟩, hf z⟩

private theorem predict (L : Labels) (c : Test ↪ I) (d : DiamondSequence)
    (cut : I → I) (A : Set Test) :
    ∃ i, (∀ j < i, cut j < i) ∧ c ⁻¹' d.guess i ⊆ A ∧
      ∀ (n : ℕ) (q : Pattern n), Old i q → Reflects L i q A (c ⁻¹' d.guess i) := by
  classical
  choose u hu using fun n (q : Pattern n) ↦ threshold L c A q
  choose v hv using fun a : I ↦ exists_bound_of_countable
    ((countable_iUnion fun n ↦ (patterns_countable a n).image (u n)).insert (cut a))
  have hc : IsClub {i : I | ∀ j < i, v j < i} :=
    IsClub.diag omegaOne_cof_ne_aleph0 fun j ↦ isClub_Ioi (v j)
  obtain ⟨i, hi, hi₀, hc'⟩ := d.stationary (c '' A)
    ((isClub_Ioi (⊥ : I)).inter omegaOne_cof_ne_aleph0 hc)
  change d.guess i = c '' A ∩ Iio i at hi
  change ∀ j < i, v j < i at hc'
  refine ⟨i, fun j hj ↦ lt_trans (hv j (mem_insert _ _)) (hc' j hj), ?_, ?_⟩
  · rintro t ht
    rw [hi] at ht
    obtain ⟨w, hw, he⟩ := ht.1
    exact c.injective he ▸ hw
  intro n q hq
  obtain ⟨a, ha, he⟩ := old_bound hi₀ hq
  rw [hi]
  exact hu n q i (lt_trans (hv a (mem_insert_of_mem _
    (mem_iUnion.mpr ⟨n, mem_image_of_mem _ he⟩))) (hc' a ha))


private theorem choose_plan (hd : Diamond) :
    ∃ p : Plan, (∃ L, Supported L p) ∧ ¬ {t | p t = some .full}.Countable ∧
      ∀ A : Set Test, (∀ g, Valid p g → ∃ T ∈ A, Hits T g) →
      ∃ B ⊆ A, B.Countable ∧ ∀ g, Valid p g → ∃ T ∈ B, Hits T g := by
  classical
  obtain ⟨L⟩ := labels_exist hd.continuum_hypothesis
  obtain ⟨c⟩ := code_exists hd
  obtain ⟨d⟩ := hd
  obtain ⟨p, cut, hp, hf, hr⟩ := assignments L (fun i ↦ c ⁻¹' d.guess i)
  refine ⟨p, ⟨L, hp⟩, ?_, fun A ha ↦ ?_⟩
  · intro hn
    obtain ⟨b, hb⟩ := exists_bound_of_countable (hn.preimage L.inj)
    exact (hf b).1.not_ge (le_of_lt (hb (hf b).2))
  obtain ⟨i, hcut, hs, href⟩ := predict L c d cut A
  have hc : (Iio i).Countable := countable_coe_iff.mp inferInstance
  refine ⟨c ⁻¹' d.guess i, hs, (hc.mono (d.below i)).preimage c.injective, ?_⟩
  by_contra! hn
  obtain ⟨g, hg, he⟩ := hn
  obtain ⟨f, hv, he, hconst⟩ := hr i hcut ⟨g, hg, fun T ht _ ↦ he T ht⟩
  obtain ⟨T, ht, hit⟩ := ha f hv
  obtain ⟨n, q, b, ho, hb, hi, hfit, hz⟩ := pattern_of_hit hp hv hconst hit
  obtain ⟨y, ⟨S, ⟨hs, hse⟩, hsf⟩, hys⟩ :=
    hz _ (href n q ho b hb hi ⟨T, ht, hfit⟩)
  exact he S hs hse (hys _ hsf)

private def InTest {p : Plan} (T : Test) (f : CpSpace (X p)) :=
  Hits T (f.val ∘ point p)

private theorem test_basis {p : Plan} {U : Set (CpSpace (X p))} (hu : IsOpen U)
    {f : CpSpace (X p)} (hf : f ∈ U) : ∃ T, InTest T f ∧ ∀ g, InTest T g → g ∈ U := by
  classical
  have h := isTopologicalBasis_subtype (isTopologicalBasis_pi
    (fun _ : X p ↦ isBasis_countableBasis ℝ)) (fun f ↦ Continuous f)
  obtain ⟨_, ⟨_, ⟨V, F, hv, rfl⟩, rfl⟩, hF, hsub⟩ := h.exists_subset_of_mem_open hf hu
  choose z hz using point_surjective p
  let a (x : F) : Coord × Box := (z x.val, ⟨V x.val, hv _ x.property⟩)
  refine ⟨F.attach.image a, ?_, fun g hg ↦ hsub ?_⟩
  · intro b hb
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hb
    change f.val (point p (z x.val)) ∈ V x.val
    rw [hz]
    exact hF x.val x.property
  intro x hx
  have hm := hg _ (Finset.mem_image.mpr ⟨⟨x, hx⟩, F.mem_attach _, rfl⟩)
  change g.val (point p (z x)) ∈ V x at hm
  rw [hz] at hm
  exact hm

/-- The chosen resolution has Lindelöf pointwise function space and uncountably
many full fibres. -/
public theorem resolution (hd : Diamond) :
    ∃ p : Plan, (∃ L, Supported L p) ∧ ¬ {t | p t = some .full}.Countable ∧
      LindelofSpace (CpSpace (X p)) := by
  classical
  obtain ⟨p, hsup, hp, select⟩ := choose_plan hd
  refine ⟨p, hsup, hp, ⟨isLindelof_iff_countable_subcover.mpr ?_⟩⟩
  intro J U hu hc
  let A := {T : Test | ∃ j, ∀ f : CpSpace (X p), InTest T f → f ∈ U j}
  have hcov (g : Coord → ℝ) (hg : Valid p g) : ∃ T ∈ A, Hits T g := by
    obtain ⟨f, rfl⟩ := write_valid hg
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ f))
    obtain ⟨T, hf, ht⟩ := test_basis (hu j) hj
    exact ⟨T, ⟨j, ht⟩, hf⟩
  obtain ⟨B, hba, hb, h⟩ := select A hcov
  choose j hj using fun T : B ↦ (show ∃ j, ∀ f : CpSpace (X p), InTest T.val f → f ∈ U j
    from hba T.property)
  have := hb.to_subtype
  refine ⟨range j, countable_range _, fun f _ ↦ ?_⟩
  obtain ⟨T, hT, hit⟩ := h _ (read_valid p f)
  exact mem_iUnion₂.mpr ⟨_, mem_range_self ⟨T, hT⟩, hj ⟨T, hT⟩ f hit⟩

end TopologyByExample.OpenProblems.Resolved.SplitSquare
