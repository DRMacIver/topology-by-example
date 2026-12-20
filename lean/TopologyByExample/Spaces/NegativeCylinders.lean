/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TsabanDSpace

/-!
# Negative cylinders and a non-D space with Lindelöf finite powers under CH

Adapt the construction of Tsaban, *A consistent solution of the D-space Problem*,
to negative cylinders. An admissible support meets a converging sequence of earlier
labels only finitely often. This avoidance condition survives finite unions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Negative

open Tsaban

variable (D : ConstructionData)

private abbrev Stage := Cantor × Set Cantor

private def step (a : Ω) (prev : ∀ b, b < a → Stage) : Stage := by
  classical
  let ok : Set Cantor := {y | y ∈ PowBelow a ∧
    ∀ b (hb : b < a) (z : Cantor), z ∈ (prev b hb).2 →
    ∀ u : ℕ → Iio a, Function.Injective u →
      Tendsto (fun n ↦ (prev (u n).val (u n).property).1) atTop (𝓝 z) →
      ∀ᶠ n in atTop, y (u n) = false}
  exact (if ∃ b, ∃ (hb : b < a), D.q a ∈ (prev b hb).2 then D.q a else fun _ ↦ false, ok)

private def stage : Ω → Stage := WellFoundedLT.fix (step D)
private def x (a : Ω) : Cantor := (stage D a).1
private def ok (a : Ω) := (stage D a).2

private theorem ok_iff (a : Ω) (y : Cantor) : y ∈ ok D a ↔ y ∈ PowBelow a ∧
    ∀ b < a, ∀ z ∈ ok D b, ∀ u : ℕ → Iio a, Function.Injective u →
      Tendsto (fun n ↦ x D (u n)) atTop (𝓝 z) →
      ∀ᶠ n in atTop, y (u n) = false := by
  unfold ok stage x
  rw [WellFoundedLT.fix_eq (ind := step D)]
  rfl

open Classical in
private theorem x_eq (a : Ω) :
    x D a = if ∃ b < a, D.q a ∈ ok D b then D.q a else fun _ ↦ false := by
  unfold x stage
  rw [WellFoundedLT.fix_eq]
  apply if_congr _ rfl rfl
  exact exists_congr fun b ↦ exists_prop

private theorem admitted (a : Ω) : ∃ b ≤ a, x D a ∈ ok D b := by
  classical
  rw [x_eq]
  split
  · rename_i h
    obtain ⟨b, hb, hy⟩ := h
    exact ⟨b, hb.le, hy⟩
  exact ⟨a, le_rfl, (ok_iff _ _ _).mpr ⟨fun _ _ ↦ rfl, fun _ _ _ _ _ _ _ ↦
    Eventually.of_forall fun _ ↦ rfl⟩⟩

private theorem below (a : Ω) : x D a ∈ PowBelow a := by
  obtain ⟨b, hb, hy⟩ := admitted D a
  exact fun i hi ↦ ((ok_iff _ _ _).mp hy).1 i (hb.trans hi)

private theorem small {a : Ω} {y : Cantor} (h : y ∈ PowBelow a) : (support y).Countable := by
  apply (OmegaOne.countable_Iio a).mono
  intro i hi
  by_contra hn
  exact Bool.noConfusion ((show y i = true from hi).symm.trans (h i (le_of_not_gt hn)))

private theorem appears {a : Ω} {y : Cantor} (h : y ∈ ok D a) : ∃ i, x D i = y := by
  classical
  obtain ⟨i, hi, he⟩ := D.hq y (small ((ok_iff _ _ _).mp h).1) a
  exact ⟨i, by rw [x_eq, he, ite_eq_left ⟨a, hi, h⟩]⟩

private theorem trunc_admitted (a d : Ω) : ∃ b ≤ d, trunc d (x D a) ∈ ok D b := by
  obtain ⟨c, _, hc⟩ := admitted D a
  obtain ⟨hp, hs⟩ := (ok_iff _ _ _).mp hc
  rcases le_total c d with h | h
  · rw [trunc_eq_of_mem_powBelow (fun i hi ↦ hp i (h.trans hi))]
    exact ⟨c, h, hc⟩
  refine ⟨d, le_rfl, (ok_iff _ _ _).mpr ⟨trunc_mem_powBelow _ _, ?_⟩⟩
  intro b hb z hz u hu ht
  let v (n) : Iio c := ⟨u n, lt_of_lt_of_le (u n).property h⟩
  have hv : Function.Injective v :=
    fun _ _ he ↦ hu (Subtype.ext (congrArg (fun z : Iio c ↦ z.val) he))
  exact (hs b (hb.trans_le h) z hz v hv ht).mono fun n hn ↦ by
    simpa only [trunc, ite_eq_left (show (u n).val < d from (u n).property)] using hn

private def basic (B H : Finset Ω) := {a : Ω | (∀ i ∈ B, x D a i = false) ∧ a ∉ H}

@[instance_reducible]
private def topo : TopologicalSpace Ω where
  IsOpen U := ∀ a ∈ U, ∃ B H, a ∈ basic D B H ∧ basic D B H ⊆ U
  isOpen_univ a _ := ⟨∅, ∅, by simp [basic], subset_univ _⟩
  isOpen_sUnion S hs a h := by
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
    obtain ⟨B, H, hm, ht⟩ := hs U hu a ha
    exact ⟨B, H, hm, ht.trans (subset_sUnion_of_mem hu)⟩
  isOpen_inter U V hu hv a h := by
    obtain ⟨B, H, hm, ht⟩ := hu a h.1
    obtain ⟨C, G, hn, hs⟩ := hv a h.2
    refine ⟨B ∪ C, H ∪ G, ?_, ?_⟩
    · simp only [basic, mem_ofPred, Finset.mem_union, not_or] at hm hn ⊢
      exact ⟨fun i hi ↦ hi.elim (hm.1 i) (hn.1 i), hm.2, hn.2⟩
    intro i hi
    simp only [basic, mem_ofPred, Finset.mem_union, not_or] at hi
    exact ⟨ht ⟨fun j hj ↦ hi.1 j (.inl hj), hi.2.1⟩, hs ⟨fun j hj ↦ hi.1 j (.inr hj), hi.2.2⟩⟩

private theorem splitRanks {m : ℕ} (r : Ω → Fin m → Ω) {T : Set Ω} (ht : ¬ T.Countable) :
    ∃ b : Ω, ∀ d : Ω, ∃ a ∈ T, d < a ∧ ∀ i, r a i ≤ b ∨ d < r a i := by
  classical
  have hne : (atTop ⊓ 𝓟 T : Filter Ω).NeBot := by
    rw [inf_principal_neBot_iff]
    intro U hu
    obtain ⟨a, ha⟩ := mem_atTop_sets.mp hu
    by_contra! h
    exact ht ((OmegaOne.countable_Iic a).mono fun y hy ↦ le_of_not_ge fun hh ↦
      (show y ∉ U ∩ T by simp [h]) ⟨ha y hh, hy⟩)
  let u := Ultrafilter.of (atTop ⊓ 𝓟 T : Filter Ω)
  have hu : (u : Filter Ω) ≤ atTop ⊓ 𝓟 T := Ultrafilter.of_le _
  have aux (i : Fin m) : ∃ b, ∀ d, ∀ᶠ a in (u : Filter Ω), r a i ≤ b ∨ d < r a i := by
    by_cases h : ∃ b, ∀ᶠ a in (u : Filter Ω), r a i ≤ b
    · obtain ⟨b, hb⟩ := h
      exact ⟨b, fun _ ↦ hb.mono fun _ hh ↦ Or.inl hh⟩
    push Not at h
    exact ⟨⊥, fun d ↦ (h d).mono fun _ hh ↦ Or.inr hh⟩
  choose b hb using aux
  obtain ⟨c, hc⟩ := (finite_range b).bddAbove
  refine ⟨c, fun d ↦ ?_⟩
  have h : ∀ᶠ a in (u : Filter Ω), a ∈ T := (hu.trans inf_le_right) (mem_principal_self T)
  obtain ⟨a, ha, hd, hr⟩ := (h.and (((eventually_gt_atTop d).filter_mono
    (hu.trans inf_le_left)).and (eventually_all.mpr fun i ↦ hb i d))).exists
  exact ⟨a, ha, hd, fun i ↦ (hr i).imp_left fun hh ↦ hh.trans (hc (mem_range_self i))⟩

private theorem highPetals {S : Ω → Finset Ω} {T : Set Ω}
    (ht : ¬ T.Countable) (hd : T.Pairwise (fun a b ↦ Disjoint (S a) (S b))) (b : Ω) :
    ¬ {a ∈ T | ∀ i ∈ S a, b < i}.Countable := by
  classical
  intro h
  let B := {a ∈ T | ∃ i ∈ S a, i ≤ b}
  choose f hf hl using fun a : B ↦ a.property.2
  have hi : Function.Injective f := by
    intro a c he
    by_contra hn
    exact Finset.disjoint_left.mp (hd a.property.1 c.property.1 (fun h ↦ hn (Subtype.ext h)))
      (hf a) (he.symm ▸ hf c)
  have : Countable (Iic b) := (OmegaOne.countable_Iic b).to_subtype
  have hc : B.Countable := countable_coe_iff.mp
    (Function.Injective.countable (f := fun a ↦ (⟨f a, hl a⟩ : Iic b))
      (fun _ _ he ↦ hi (congrArg Subtype.val he)))
  apply ht
  refine (h.union hc).mono fun a ha ↦ ?_
  by_cases he : ∀ i ∈ S a, b < i
  · exact Or.inl ⟨ha, he⟩
  push Not at he
  exact Or.inr ⟨ha, he⟩

private theorem petals {m : ℕ} (z : Ω → Fin m → Ω)
    (S : Ω → Finset Ω) {T : Set Ω} (ht : ¬ T.Countable)
    (hd : T.Pairwise (fun a b ↦ Disjoint (S a) (S b))) :
    ∃ a ∈ T, ∃ c ∈ T, a < c ∧
      ∀ i, ∀ t ∈ S a, x D (z c i) t = false ∧ z c i ≠ t := by
  classical
  choose r _ hr using admitted D
  obtain ⟨b, hb⟩ := splitRanks (fun a i ↦ r (z a i)) ht
  have hh := highPetals ht hd b
  have hcard := lt_aleph_one_iff.mp.mt (le_aleph0_iff_set_countable.mp.mt hh)
  obtain ⟨k, hk⟩ := Morita.exists_fiber_card_le isRegular_aleph_one
    (le_of_not_gt hcard) (fun a ↦ (S a).card) (by rw [mk_nat]; exact aleph0_lt_aleph_one)
  let A := {a ∈ T | ∀ i ∈ S a, b < i} ∩ (fun a ↦ (S a).card) ⁻¹' {k}
  have ha : ¬ A.Countable := fun h ↦ (aleph0_lt_aleph_one.trans_le hk).not_ge
    (le_aleph0_iff_set_countable.mpr h)
  have hn : A.Nonempty :=
    by_contra fun hh ↦ ha ((not_nonempty_iff_eq_empty.mp hh).symm ▸ countable_empty)
  by_cases h : k = 0
  · obtain ⟨a, hA⟩ := hn
    obtain ⟨c, hc, hac, _⟩ := hb a
    have he : S a = ∅ := Finset.card_eq_zero.mp ((show (S a).card = k from hA.2).trans h)
    exact ⟨a, hA.1.1, c, hc, hac, by simp [he]⟩
  have hp : 0 < k := Nat.pos_of_ne_zero h
  let f (a : A) : Fin k → Ω := (S a.val).orderEmbOfFin (show (S a.val).card = k from a.property.2)
  have hf (a : A) : range (f a) = (S a.val : Set Ω) := Finset.range_orderEmbOfFin _ _
  have hi : Function.Injective f := by
    intro a c he
    by_contra hn
    let j : Fin k := ⟨0, hp⟩
    have hmem (a : A) : f a j ∈ S a.val := by
      rw [← Finset.mem_coe, ← hf]; exact mem_range_self j
    exact Finset.disjoint_left.mp (hd a.property.1.1 c.property.1.1 (fun h ↦ hn (Subtype.ext h)))
      (hmem a) (he.symm ▸ hmem c)
  obtain ⟨d, _, happrox⟩ := exists_approx_ordinal hp (range f) (x D)
    (fun a ↦ small (below D a)) b
  have hex : ∃ a : A, ¬ TupleBelow d (f a) := by
    by_contra! hall
    have : Countable (Iio d) := (OmegaOne.countable_Iio d).to_subtype
    let g (a : A) (i : Fin k) : Iio d := ⟨f a i, hall a i⟩
    have hg : Function.Injective g := fun _ _ he ↦ hi
      (funext fun i ↦ congrArg Subtype.val (congrFun he i))
    exact ha (countable_coe_iff.mp hg.countable)
  obtain ⟨a, hfa⟩ := hex
  obtain ⟨s, hs, hm, htend⟩ := happrox (f a) (mem_range_self _) hfa
  choose w hw using fun n ↦ (hm n).1
  obtain ⟨l, hl⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (w n).val)
  obtain ⟨c, hc, hdc, hrc⟩ := hb (max l d)
  have hinj (j : Fin k) : Function.Injective (fun n ↦ s n j) := by
    intro p q he
    by_contra hn
    have hw' : (w p).val ≠ (w q).val := fun hh ↦ hn (hs (by
      rw [← hw p, ← hw q, show w p = w q from Subtype.ext hh]))
    have hmem (p : ℕ) : s p j ∈ S (w p).val := by
      rw [← Finset.mem_coe, ← hf, hw]
      exact mem_range_self j
    exact Finset.disjoint_left.mp (hd (w p).property.1.1 (w q).property.1.1 hw')
      (hmem p) (by rw [show s p j = s q j from he]; exact hmem q)
  have hev (i : Fin m) (j : Fin k) :
      ∀ᶠ n in atTop, x D (z c i) (s n j) = false ∧ z c i ≠ s n j := by
    have he : ∀ᶠ n in atTop, z c i ≠ s n j := by
      have h' := (hinj j).tendsto_cofinite.eventually
        (finite_singleton (z c i)).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at h'
      exact h'.mono fun _ hh he ↦ hh he.symm
    refine Filter.Eventually.and ?_ he
    obtain ⟨hsupp, havoid⟩ := (ok_iff _ _ _).mp (hr (z c i))
    rcases hrc i with h | h
    · refine Eventually.of_forall fun n ↦ hsupp _ (h.trans ?_)
      apply le_of_lt
      apply (w n).property.1.2
      rw [← Finset.mem_coe, ← hf, hw]
      exact mem_range_self j
    obtain ⟨p, hp, hq⟩ := trunc_admitted D (f a j) d
    have hg := lt_of_le_of_lt (le_max_right l d) h
    let v (n) : Iio (r (z c i)) := ⟨s n j, ((hm n).2 j).trans hg⟩
    have hv : Function.Injective v := fun _ _ he ↦ hinj j (congrArg Subtype.val he)
    exact havoid p (hp.trans_lt hg) _ hq v hv (htend j)
  obtain ⟨n, hn⟩ := (eventually_all.mpr fun i ↦ eventually_all.mpr (hev i)).exists
  refine ⟨_, (w n).property.1.1, _, hc,
    lt_of_le_of_lt ((hl (mem_range_self n)).trans (le_max_left _ _)) hdc, ?_⟩
  intro i t ht
  rw [← Finset.mem_coe, ← hf, hw] at ht
  obtain ⟨j, rfl⟩ := ht
  exact hn i j

private theorem basicPair {m : ℕ} (z : Ω → Fin m → Ω)
    (B H : Ω → Fin m → Finset Ω) (hh : ∀ a i, z a i ∈ basic D (B a i) (H a i)) :
    ∃ a c, a < c ∧ ∀ i, z c i ∈ basic D (B a i) (H a i) := by
  classical
  let S (a) := Finset.univ.biUnion fun i ↦ B a i ∪ H a i
  have hΩcard : ℵ₁ ≤ #(Set.univ : Set Ω) := by rw [mk_univ, card_Omega]
  obtain ⟨T, -, hTcard, R, _, hTdisj⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hΩcard S
  let label (a) (i : Fin m) (r : R) := (decide (r.val ∈ B a i), decide (r.val ∈ H a i))
  have hsmall : #(Fin m → R → Bool × Bool) < ℵ₁ := mk_le_aleph0.trans_lt aleph0_lt_aleph_one
  obtain ⟨f, hf⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hTcard label hsmall
  let A := T ∩ label ⁻¹' {f}
  have ha : ¬ A.Countable := fun h ↦ (aleph0_lt_aleph_one.trans_le hf).not_ge
    (le_aleph0_iff_set_countable.mpr h)
  obtain ⟨a, ha, c, hc, hac, hpair⟩ :=
    petals D z (fun a ↦ S a \ R) ha (fun _ h _ h' hne ↦ hTdisj h.1 h'.1 hne)
  refine ⟨a, c, hac, fun i ↦ ?_⟩
  have he (r : R) : label a i r = label c i r :=
    congrFun (congrFun ((show label a = f from ha.2).trans (show label c = f from hc.2).symm) i) r
  constructor
  · intro j hj
    by_cases h : j ∈ R
    · apply (hh c i).1
      have he' := congrArg Prod.fst (he ⟨j, h⟩)
      simpa [label, hj] using he'
    exact (hpair i j (Finset.mem_sdiff.mpr ⟨Finset.mem_biUnion.mpr
      ⟨i, Finset.mem_univ _, Finset.mem_union_left _ hj⟩, h⟩)).1
  intro hj
  by_cases h : z c i ∈ R
  · apply (hh c i).2
    have he' := congrArg Prod.snd (he ⟨z c i, h⟩)
    simpa [label, hj] using he'
  exact (hpair i _ (Finset.mem_sdiff.mpr ⟨Finset.mem_biUnion.mpr
    ⟨i, Finset.mem_univ _, Finset.mem_union_right _ hj⟩, h⟩)).2 rfl

private theorem power (m : ℕ) : letI := topo D; HereditarilyLindelofSpace (Fin m → Ω) := by
  let := topo D
  refine OpenProblems.Solutions.MooreLSpace.hereditarilyLindelofSpace_of_forall_not_rightSeparated
    isTopologicalBasis_opens ?_
  intro z U ho hm
  have aux (a) : ∃ B H : Fin m → Finset Ω, (∀ i, z a i ∈ basic D (B i) (H i)) ∧
      ∀ y : Fin m → Ω, (∀ i, y i ∈ basic D (B i) (H i)) → y ∈ U a := by
    obtain ⟨S, v, hv, hsub⟩ := isOpen_pi_iff.mp (show IsOpen (U a) from ho a) _ (hm a)
    have h (i) : ∃ B H, z a i ∈ basic D B H ∧ (i ∈ S → basic D B H ⊆ v i) := by
      by_cases h : i ∈ S
      · obtain ⟨B, H, hx, hs⟩ := (hv i h).1 _ (hv i h).2
        exact ⟨B, H, hx, fun _ ↦ hs⟩
      exact ⟨∅, ∅, by simp [basic], fun hh ↦ (h hh).elim⟩
    choose B H hb hh using h
    exact ⟨B, H, hb, fun y hy ↦ hsub fun i hi ↦ hh i hi (hy i)⟩
  choose B H hb hh using aux
  obtain ⟨a, c, hac, h⟩ := basicPair D z B H hb
  exact ⟨a, c, hac, hh a _ h⟩

private theorem t1 : letI := topo D; T1Space Ω := by
  let := topo D
  constructor
  intro a
  rw [← isOpen_compl_iff]
  intro b h
  exact ⟨∅, {a}, by simpa [basic] using h, by simp [basic]⟩

private theorem nonD : letI := topo D; LindelofSpace Ω → ¬ VanDouwenDSpace Ω := by
  classical
  let := topo D
  intro hl hd
  obtain ⟨A, hclosed, hdisc, hcov⟩ := hd (fun a ↦ basic D {a} ∅)
    (fun a ↦ ⟨by simp [basic, below D a a le_rfl], fun _ hh ↦ ⟨_, _, hh, subset_rfl⟩⟩)
  have hc : A.Countable := hclosed.isLindelof.countable_of_isDiscrete hdisc
  obtain ⟨l, hl⟩ := OmegaOne.bddAbove_of_countable hc
  let d := Order.succ l
  let y : Cantor := fun i ↦ decide (i ∈ A)
  have hy : y ∈ ok D d := by
    refine (ok_iff _ _ _).mpr ⟨?_, ?_⟩
    · intro i hi
      exact decide_eq_false (fun h ↦ (Order.lt_succ l).not_ge (hi.trans (hl h)))
    intro b hb w hw u hu ht
    obtain ⟨p, rfl⟩ := appears D hw
    have hinj : Function.Injective (fun n ↦ (u n).val) := Subtype.val_injective.comp hu
    have ev : ∀ᶠ n in atTop, (u n).val ∉ A := by
      obtain ⟨V, hv, hp, hmiss⟩ :
          ∃ V : Set Ω, IsOpen V ∧ p ∈ V ∧ ∀ z ∈ V, z ∈ A → z = p := by
        by_cases h : p ∈ A
        · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdisc p h
          exact ⟨V, hv, ((Set.ext_iff.mp he p).mpr (mem_singleton p)).1,
            fun z hz ha ↦ (Set.ext_iff.mp he z).mp ⟨hz, ha⟩⟩
        exact ⟨Aᶜ, hclosed.isOpen_compl, h, fun _ h ha ↦ (h ha).elim⟩
      obtain ⟨B, H, hm, hs⟩ := hv p hp
      have avoid := hinj.tendsto_cofinite.eventually
        (H.finite_toSet.insert p).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at avoid
      have hev : ∀ᶠ n in atTop, ∀ i ∈ B, x D (u n) i = false := by
        refine (eventually_all_finite B.finite_toSet).mpr fun i hi ↦ ?_
        exact ((continuous_apply i).tendsto _ |>.comp ht).eventually
          ((isOpen_discrete {false}).mem_nhds (hm.1 i hi))
      filter_upwards [avoid, hev] with n hn hn' ha
      exact hn (Or.inl (hmiss _ (hs ⟨hn', fun hh ↦ hn (Or.inr hh)⟩) ha))
    exact ev.mono fun n h ↦ decide_eq_false h
  obtain ⟨p, hp⟩ := appears D hy
  have hh : p ∈ ⋃ a ∈ A, basic D {a} ∅ := by rw [hcov]; exact mem_univ _
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp hh
  simp [basic, hp, y, hi] at hh

/-- Under CH a T₁ space can have hereditarily Lindelöf finite powers and fail to be a D-space. -/
public theorem exists_nonD_of_ch (hCH : continuum.{0} = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      (∀ m : ℕ, HereditarilyLindelofSpace (Fin m → X)) ∧ T1Space X ∧ ¬ VanDouwenDSpace X := by
  obtain ⟨D⟩ := exists_constructionData_of_ch hCH
  let := topo D
  have := power D 1
  exact ⟨Ω, topo D, power D, t1 D, nonD D (LindelofSpace.of_continuous_surjective
    (continuous_apply (0 : Fin 1)) (fun z ↦ ⟨fun _ ↦ z, rfl⟩))⟩

end TopologyByExample.Negative
