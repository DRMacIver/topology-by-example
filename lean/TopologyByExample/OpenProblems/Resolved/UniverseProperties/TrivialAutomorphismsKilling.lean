/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsInduced

/-!
# Killing a nontrivial automorphism

Let `R` be a family of sets of natural numbers, the sets of a ground model, and `S` a larger
family, the sets of an extension. Let `Φ` be an automorphism of `S` modulo finite sets which
restricts to one of `R`, let `E` be in `R`, and let `Y` be a name in the ground model for the poset
of a tower whose members meet `E` in finite sets. If for every generic set `X` the set `Φ (X ∩ E)`
is, up to finite changes of `X`, the value of `Y` at `X`, then `Φ` is induced on the subsets of `E`
in `R` by a function of the ground model (`exists_inducing_relation`). So, if `Φ` is not trivial on
`E`, some generic set `X` is such that no condition compatible with it forces `Y` to be the image
of `X ∩ E` (`exists_generic_forall_not_almostEq`). The generic set then continues the tower, and
from that stage on `Y` is not the image of a set coding the tower
(`exists_extension_deciding_wrongly`).

The ground model enters through the hypotheses that certain sets, given by explicit formulas,
belong to `R`, and that generic sets meet certain dense sets, also given by formulas. No theorem
about Borel functions is used, so the proof can be read inside a transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

variable {T : Set Cond} {E : Set ℕ}

/-- The conditions which differ from the set `A` at a point of `B` beyond `k`. -/
@[expose] def hit (T : Set Cond) (B A : Set ℕ) (k : ℕ) : Set Cond :=
  {p | p ∈ towerPoset T ∧ ∃ n ∈ B, k ≤ n ∧ n ∈ p.1 ∧ ¬ (n ∈ p.2 ↔ n ∈ A)}

/-- The conditions deciding, for some `j ≥ k` which follows `i` in the relation `G` and `i'` in the
relation `G'`, that `A` is not the difference at `j` of the images of `X` and of the symmetric
difference of `X` and `Δ`. -/
@[expose] def clash (T : Set Cond) (G G' : ℕ → Set ℕ) (Δ A : Set ℕ) (k : ℕ) : Set Cond :=
  {p | p ∈ towerPoset T ∧ ∃ j, k ≤ j ∧ ∃ i i', j ∈ G i ∧ j ∈ G' i' ∧ i ∈ p.1 ∧ i' ∈ p.1 ∧
    ¬ (j ∈ A ↔ (i ∈ p.2 ↔ (i' ∈ p.2 ↔ i' ∈ Δ)))}

theorem finite_dom_inter (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {p : Cond} (hp : p ∈ towerPoset T) :
    (p.1 ∩ E).Finite := by
  obtain ⟨t, ht, h⟩ := isDom_of_mem hp
  refine ((hE t ht).union h).subset fun n hn ↦ ?_
  by_cases h' : n ∈ t.1
  exacts [.inl ⟨h', hn.2⟩, .inr (.inl ⟨hn.1, h'⟩)]

theorem isDense_hit (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {B : Set ℕ} (hBE : B ⊆ E)
    (hB : B.Infinite) (A : Set ℕ) (k : ℕ) : IsDense (towerPoset T) (hit T B A k) := by
  refine ⟨fun p hp ↦ hp.1, fun p hp ↦ ?_⟩
  obtain ⟨n, ⟨hn, hn'⟩, hk⟩ := (hB.sdiff (finite_dom_inter hE hp)).exists_gt k
  have hnp : n ∉ p.1 := fun h ↦ hn' ⟨h, hBE hn⟩
  obtain ⟨h1, h2⟩ := extend_mem hp (finite_singleton n) (disjoint_singleton_left.mpr hnp) Aᶜ
  refine ⟨_, ⟨h1, n, hn, hk.le, .inr rfl, ?_⟩, h2⟩
  have hnp' : n ∉ p.2 := fun h ↦ hnp (hp.1 h)
  simp only [mem_union, hnp', mem_inter_iff, mem_compl_iff, mem_singleton_iff, and_true, false_or]
  exact fun h ↦ iff_not_self h.symm

theorem isDense_clash (hE : ∀ t ∈ T, (t.1 ∩ E).Finite) {G G' : ℕ → Set ℕ}
    (hG : ∀ i, (G i).Finite) (hG' : ∀ i, (G' i).Finite) (hGE : ∀ i j, j ∈ G i → i ∈ E)
    (hGE' : ∀ i j, j ∈ G' i → i ∈ E) (Δ A : Set ℕ) (k : ℕ)
    (hi : {j | ∃ i i', i ≠ i' ∧ j ∈ G i ∧ j ∈ G' i'}.Infinite) :
    IsDense (towerPoset T) (clash T G G' Δ A k) := by
  classical
  refine ⟨fun p hp ↦ hp.1, fun p hp ↦ ?_⟩
  have hf := finite_dom_inter hE hp
  obtain ⟨j, ⟨⟨i, i', hne, h1, h2⟩, h3⟩, hk⟩ := (hi.sdiff ((hf.biUnion fun i _ ↦ hG i).union
    (hf.biUnion fun i _ ↦ hG' i))).exists_gt k
  have hip : i ∉ p.1 := fun h ↦ h3 (.inl (mem_biUnion (⟨h, hGE i j h1⟩ : i ∈ p.1 ∩ E) h1))
  have hip' : i' ∉ p.1 := fun h ↦ h3 (.inr (mem_biUnion (⟨h, hGE' i' j h2⟩ : i' ∈ p.1 ∩ E) h2))
  obtain ⟨h4, h5⟩ := extend_mem hp (F := {i, i'}) (by simp) (by
    rw [disjoint_left]
    rintro n (rfl | rfl)
    exacts [hip, hip']) {n | n = i ∧ (j ∈ A ↔ i' ∈ Δ)}
  refine ⟨_, ⟨h4, j, hk.le, i, i', h1, h2, .inr (.inl rfl), .inr (.inr rfl), ?_⟩, h5⟩
  have h6 : i ∉ p.2 := fun h ↦ hip (hp.1 h)
  have h7 : i' ∉ p.2 := fun h ↦ hip' (hp.1 h)
  have h8 : ¬ i' = i := fun h ↦ hne h.symm
  simp only [mem_union, h6, h7, mem_inter_iff, mem_ofPred_eq, h8, true_and, false_and, false_or,
    mem_insert_iff, true_or, and_true]
  by_cases j ∈ A <;> by_cases i' ∈ Δ <;> simp_all

private theorem symmDiff_congr {A A' B B' : Set ℕ} (h : A =* A') (h' : B =* B') :
    symmDiff A B =* symmDiff A' B' := by
  rw [almostEq_iff_eventually] at *
  filter_upwards [h, h'] with n h h'
  simp only [mem_symmDiff, h, h']

/-- A set which agrees with no member of `R` on an infinite subset of `E` in `R` has an image which
agrees with no member of `R` on an infinite subset of the image of `E`. -/
private theorem image_not_almostEq {Φ : Set ℕ → Set ℕ} {S R : Set (Set ℕ)} (hΦ : PartialAut Φ S)
    (hRS : R ⊆ S) (hRi : ∀ A ∈ R, ∀ B ∈ R, A ∩ B ∈ R) (hsurj : ∀ A ∈ R, ∃ B ∈ R, Φ B =* A)
    (hE : E ∈ R) {X : Set ℕ} (hXS : X ∈ S)
    (hX : ∀ B ∈ R, B ⊆ E → B.Infinite → ∀ A ∈ R, ¬ X ∩ B =* A) {A C : Set ℕ} (hA : A ∈ R)
    (hAE : A ⊆ Φ E) (hAi : A.Infinite) (hC : C ∈ R) : ¬ Φ (X ∩ E) ∩ A =* C := by
  intro h
  obtain ⟨B, hB, hBA⟩ := hsurj A hA
  obtain ⟨B', hB', hBC⟩ := hsurj C hC
  have h1 : Φ (E ∩ B) =* A := by
    have := (hΦ.inter _ (hRS hE) _ (hRS hB)).trans ((AlmostEq.refl (Φ E)).inter hBA)
    rwa [inter_eq_right.mpr hAE] at this
  have h2 : (E ∩ B).Infinite := fun h' ↦ hAi
    (h1.symm.finite_of_finite ((hΦ.finite _ (hRS (hRi _ hE _ hB))).mpr h'))
  refine hX _ (hRi _ hE _ hB) inter_subset_left h2 _ hB' ?_
  have hXE := hΦ.inter_mem _ hXS _ (hRS hE)
  have h3 : Φ (X ∩ (E ∩ B)) =* C := by
    rw [← inter_assoc]
    exact ((hΦ.inter _ hXE _ (hRS hB)).trans ((AlmostEq.refl _).inter hBA)).trans h
  have h4 := hΦ.inter_mem _ hXS _ (hRS (hRi _ hE _ hB))
  refine (hΦ.finite _ (hΦ.symmDiff_mem _ h4 _ (hRS hB'))).mp ?_
  exact (hΦ.symmDiff _ h4 _ (hRS hB')).finite_of_finite (h3.trans hBC.symm)

/-- The hypotheses on the ground model: `R` consists of the sets of the ground model, `𝓓` and `𝓠`
of its families of conditions and of quadruples of conditions, and `Φ` restricts to an automorphism
of `R`. The members required are given by explicit formulas. -/
structure Ground (T : Set Cond) (E : Set ℕ) (Y : Name) (Φ : Set ℕ → Set ℕ) (R : Set (Set ℕ))
    (𝓓 : Set (Set Cond)) (𝓠 : Set (Set (Fin 4 → Cond))) : Prop where
  /-- The family `T` is a tower. -/
  tower : IsTower T
  /-- The traces of the members of the tower on `E` are finite. -/
  trace_finite : ∀ t ∈ T, (t.1 ∩ E).Finite
  /-- The name is coherent. -/
  coherent : Y.Coherent (towerPoset T)
  /-- The set `E` is in the ground model. -/
  mem : E ∈ R
  /-- The sets of the ground model are closed under intersections. -/
  inter_mem : ∀ A ∈ R, ∀ B ∈ R, A ∩ B ∈ R
  /-- The sets of the ground model are closed under symmetric differences. -/
  symmDiff_mem : ∀ A ∈ R, ∀ B ∈ R, symmDiff A B ∈ R
  /-- The automorphism maps the ground model to itself. -/
  map_mem : ∀ A ∈ R, Φ A ∈ R
  /-- The automorphism is onto modulo finite sets. -/
  surj : ∀ A ∈ R, ∃ B ∈ R, Φ B =* A
  /-- The numbers following no point form a set of the ground model. -/
  idle_mem : ∀ ρ : Set ℕ, ρ.Finite → ∀ p ∈ towerPoset T, ∀ m,
    idle T E (Φ E) (Y.shift ρ) p m ∈ R
  /-- Those of them forced into the value form a set of the ground model. -/
  idleYes_mem : ∀ ρ : Set ℕ, ρ.Finite → ∀ p ∈ towerPoset T, ∀ m,
    idleYes T E (Φ E) (Y.shift ρ) p m ∈ R
  /-- The numbers following a point form a set of the ground model. -/
  follow_mem : ∀ ρ : Set ℕ, ρ.Finite → ∀ p ∈ towerPoset T, ∀ m i,
    follow T E (Φ E) (Y.shift ρ) p m i ∈ R
  /-- The dense sets of the first kind are in the ground model. -/
  hit_mem : ∀ B ∈ R, ∀ A ∈ R, ∀ k, hit T B A k ∈ 𝓓
  /-- The dense sets of the second kind are in the ground model. -/
  clash_mem : ∀ ρ : Set ℕ, ρ.Finite → ∀ p ∈ towerPoset T, ∀ m, ∀ ρ' : Set ℕ, ρ'.Finite →
    ∀ p' ∈ towerPoset T, ∀ m', ∀ Δ ∈ R, ∀ A ∈ R, ∀ k,
      clash T (follow T E (Φ E) (Y.shift ρ) p m) (follow T E (Φ E) (Y.shift ρ') p' m') Δ A k ∈ 𝓓
  /-- The dense sets which settle the relations between the values are in the ground model. -/
  settle_mem : ∀ ρ : Fin 4 → Set ℕ, (∀ k, (ρ k).Finite) → ∀ m,
    settle T E (Φ E) (fun k ↦ Y.shift (ρ k)) m ∈ 𝓠

/-- **An automorphism computed by a name is trivial.** Suppose that `X` meets the dense sets of the
ground model, and that for every `Δ ⊆ E` in the ground model the symmetric difference of `X` and `Δ`
is the first of four linked generic sets `Z k` of the extension such that `Φ (Z k ∩ E)` is the value
of the name `Y` at a finite change of `Z k`. Then `Φ` is induced on the subsets of `E` in the ground
model by one of the explicit relations `follow`, whose values are finite and pairwise disjoint. -/
theorem exists_inducing_relation {Y : Name} {Φ : Set ℕ → Set ℕ} {R S : Set (Set ℕ)}
    {𝓓 : Set (Set Cond)} {𝓠 : Set (Set (Fin 4 → Cond))} (hg : Ground T E Y Φ R 𝓓 𝓠)
    (hΦ : PartialAut Φ S) (hRS : R ⊆ S) {X : Set ℕ}
    (hX : ∀ D ∈ 𝓓, IsDense (towerPoset T) D → ∃ p ∈ D, Fits p X)
    (hZ : ∀ Δ ∈ R, Δ ⊆ E → ∃ Z : Fin 4 → Set ℕ, Z 0 = symmDiff X Δ ∧ GenericTuple T E 𝓠 Y Z ∧
      (∀ k, Z k ∈ S) ∧ ∀ k, ∃ ρ : Set ℕ, ρ.Finite ∧
        Φ (Z k ∩ E) =* Y.val (towerPoset T) (symmDiff (Z k) ρ) ∩ Φ E) :
    ∃ ρ : Set ℕ, ρ.Finite ∧ ∃ p ∈ towerPoset T, ∃ m,
      (∀ i, (follow T E (Φ E) (Y.shift ρ) p m i).Finite) ∧
      Pairwise (Function.onFun Disjoint (follow T E (Φ E) (Y.shift ρ) p m)) ∧
      ∀ Δ ∈ R, Δ ⊆ E → addMap (follow T E (Φ E) (Y.shift ρ) p m) Δ =* Φ Δ := by
  have h0 : ∅ ∈ R := by simpa using hg.symmDiff_mem E hg.mem E hg.mem
  have hcoh : ∀ B ∈ R, B ⊆ E → B.Infinite → ∀ A ∈ R, ¬ X ∩ B =* A := by
    intro B hB hBE hBi A hA h
    obtain ⟨k, hk⟩ := eventually_atTop.mp (almostEq_iff_eventually.mp h)
    obtain ⟨p, ⟨-, n, h1, h2, h3, h4⟩, h5⟩ :=
      hX _ (hg.hit_mem B hB A hA k) (isDense_hit hg.trace_finite hBE hBi A k)
    refine h4 ((h5 n h3).symm.trans ?_)
    simpa only [mem_inter_iff, h1, and_true] using hk n h2
  have main (Δ : Set ℕ) (hΔ : Δ ∈ R) (hΔE : Δ ⊆ E) : symmDiff X Δ ∈ S ∧ ∃ ρ : Set ℕ, ρ.Finite ∧
      ∃ p ∈ towerPoset T, ∃ m, (∀ i, (follow T E (Φ E) (Y.shift ρ) p m i).Finite) ∧
        Pairwise (Function.onFun Disjoint (follow T E (Φ E) (Y.shift ρ) p m)) ∧
        (idle T E (Φ E) (Y.shift ρ) p m).Finite ∧
        Φ (symmDiff X Δ ∩ E) =* addMap (follow T E (Φ E) (Y.shift ρ) p m) (symmDiff X Δ) := by
    obtain ⟨Z, hZ0, hZg, hZS, hZv⟩ := hZ Δ hΔ hΔE
    obtain ⟨ρ, hρ, p, hp, m, hd, hi⟩ :=
      hZg.exists_image hg.tower hg.coherent hΦ (hRS hg.mem) hZS hg.settle_mem hZv
    rw [hZ0] at hi
    have hXS := hZ0 ▸ hZS 0
    have hcoh' : ∀ B ∈ R, B ⊆ E → B.Infinite → ∀ A ∈ R, ¬ symmDiff X Δ ∩ B =* A := by
      intro B hB hBE hBi A hA h
      refine hcoh B hB hBE hBi _ (hg.symmDiff_mem A hA _ (hg.inter_mem Δ hΔ B hB)) ?_
      rw [almostEq_iff_eventually] at h ⊢
      filter_upwards [h] with n h
      rw [mem_symmDiff, ← h]
      simp only [mem_inter_iff, mem_symmDiff]
      by_cases n ∈ X <;> by_cases n ∈ Δ <;> by_cases n ∈ B <;> simp_all
    have hno {A C : Set ℕ} := image_not_almostEq (A := A) (C := C) hΦ hRS hg.inter_mem hg.surj
      hg.mem hXS hcoh'
    set G := follow T E (Φ E) (Y.shift ρ) p m
    have hidle : (idle T E (Φ E) (Y.shift ρ) p m).Finite := by
      by_contra hinf
      refine hno (hg.idle_mem ρ hρ p hp m) (fun j hj ↦ hj.1) hinf
        (hg.idleYes_mem ρ hρ p hp m) ?_
      rw [almostEq_iff_eventually] at hi ⊢
      filter_upwards [hi] with j hi
      rw [mem_inter_iff, hi]
      constructor
      · rintro ⟨h | h, h'⟩
        · obtain ⟨i, -, h⟩ := mem_iUnion₂.mp h
          exact (h'.2.2 i h).elim
        · exact h
      · exact fun h ↦ ⟨.inr h, h.1⟩
    have hi' : Φ (symmDiff X Δ ∩ E) =* addMap G (symmDiff X Δ) := by
      refine hi.trans ?_
      have h1 : ∀ᶠ j in atTop, j ∉ idle T E (Φ E) (Y.shift ρ) p m := by
        rw [← Nat.cofinite_eq_atTop]
        exact hidle.eventually_cofinite_notMem
      rw [almostEq_iff_eventually]
      filter_upwards [h1] with j h1
      exact ⟨fun h ↦ h.resolve_right fun h ↦ h1 h.1, .inl⟩
    refine ⟨hXS, ρ, hρ, p, hp, m, fun i ↦ ?_, hd, hidle, hi'⟩
    by_contra hinf
    have hsub : G i ⊆ Φ E := fun j hj ↦ hj.2.2.1
    have hcase {j : ℕ} (hj : j ∈ G i) : j ∈ addMap G (symmDiff X Δ) ↔ i ∈ symmDiff X Δ := by
      refine ⟨fun h ↦ ?_, fun h ↦ mem_biUnion h hj⟩
      obtain ⟨i', h1, h2⟩ := mem_iUnion₂.mp h
      by_contra hn
      exact disjoint_left.mp (hd fun h : i' = i ↦ hn (h ▸ h1)) h2 hj
    by_cases h : i ∈ symmDiff X Δ
    · refine hno (hg.follow_mem ρ hρ p hp m i) hsub hinf (hg.follow_mem ρ hρ p hp m i) ?_
      rw [almostEq_iff_eventually] at hi' ⊢
      filter_upwards [hi'] with j hi'
      rw [mem_inter_iff, hi']
      exact ⟨fun h ↦ h.2, fun h' ↦ ⟨(hcase h').mpr h, h'⟩⟩
    · refine hno (hg.follow_mem ρ hρ p hp m i) hsub hinf h0 ?_
      rw [almostEq_iff_eventually] at hi' ⊢
      filter_upwards [hi'] with j hi'
      rw [mem_inter_iff, hi']
      exact ⟨fun h' ↦ (h ((hcase h'.2).mp h'.1)).elim, fun h' ↦ h'.elim⟩
  obtain ⟨hXS, ρ, hρ, p, hp, m, hf, hd, hidle, hi⟩ := main ∅ h0 (empty_subset E)
  have he : symmDiff X ∅ = X := symmDiff_bot X
  rw [he] at hXS hi
  refine ⟨ρ, hρ, p, hp, m, hf, hd, fun Δ hΔ hΔE ↦ ?_⟩
  obtain ⟨hXS', ρ', hρ', p', hp', m', hf', hd', hidle', hi'⟩ := main Δ hΔ hΔE
  set G := follow T E (Φ E) (Y.shift ρ) p m with hG
  set G' := follow T E (Φ E) (Y.shift ρ') p' m' with hG'
  have hcase {H : ℕ → Set ℕ} (hH : Pairwise (Function.onFun Disjoint H)) {i j : ℕ} {Z : Set ℕ}
      (hj : j ∈ H i) : j ∈ addMap H Z ↔ i ∈ Z := by
    refine ⟨fun h ↦ ?_, fun h ↦ mem_biUnion h hj⟩
    obtain ⟨i', h1, h2⟩ := mem_iUnion₂.mp h
    by_contra hn
    exact disjoint_left.mp (hH fun h : i' = i ↦ hn (h ▸ h1)) h2 hj
  -- the image of `Δ` is the difference of the images of the two generic sets
  have hdiff : Φ Δ =* symmDiff (addMap G X) (addMap G' (symmDiff X Δ)) := by
    have h1 : symmDiff (X ∩ E) (symmDiff X Δ ∩ E) = Δ := by
      ext n
      have := @hΔE n
      simp only [mem_symmDiff, mem_inter_iff]
      by_cases n ∈ X <;> by_cases n ∈ Δ <;> by_cases n ∈ E <;> simp_all
    have h2 := hΦ.symmDiff _ (hΦ.inter_mem _ hXS _ (hRS hg.mem)) _
      (hΦ.inter_mem _ hXS' _ (hRS hg.mem))
    rw [h1] at h2
    exact h2.trans (symmDiff_congr hi hi')
  have hbad : {j | ∃ i i', i ≠ i' ∧ j ∈ G i ∧ j ∈ G' i'}.Finite := by
    by_contra hinf
    obtain ⟨k, hk⟩ := eventually_atTop.mp (almostEq_iff_eventually.mp hdiff)
    obtain ⟨q, ⟨-, j, h1, i, i', h2, h3, h4, h5, h6⟩, h7⟩ :=
      hX _ (hg.clash_mem ρ hρ p hp m ρ' hρ' p' hp' m' Δ hΔ _ (hg.map_mem Δ hΔ) k)
        (isDense_clash hg.trace_finite hf hf' (fun i j h ↦ h.1) (fun i j h ↦ h.1) Δ (Φ Δ) k hinf)
    refine h6 ?_
    rw [hk j h1, mem_symmDiff, hcase hd h2, hcase hd' h3, mem_symmDiff, ← h7 i h4, ← h7 i' h5]
    by_cases i ∈ X <;> by_cases i' ∈ X <;> by_cases i' ∈ Δ <;> simp_all
  have hsub : Φ Δ ∩ Φ E =* Φ Δ := by
    have := hΦ.inter _ (hRS hΔ) _ (hRS hg.mem)
    rw [inter_eq_left.mpr hΔE] at this
    exact this.symm
  have hev {A : Set ℕ} (hA : A.Finite) : ∀ᶠ j in atTop, j ∉ A := by
    rw [← Nat.cofinite_eq_atTop]
    exact hA.eventually_cofinite_notMem
  rw [almostEq_iff_eventually] at hdiff hsub ⊢
  filter_upwards [hdiff, hsub, hev hbad, hev hidle, hev hidle', eventually_ge_atTop m,
    eventually_ge_atTop m'] with j h1 h2 h3 h4 h5 h6 h7
  by_cases hj : j ∈ Φ E
  · have h8 : ∃ i, j ∈ G i := by
      by_contra! h
      exact h4 ⟨hj, h6, h⟩
    have h9 : ∃ i, j ∈ G' i := by
      by_contra! h
      exact h5 ⟨hj, h7, h⟩
    obtain ⟨i, h8⟩ := h8
    obtain ⟨i', h9⟩ := h9
    obtain rfl : i = i' := by
      by_contra hne
      exact h3 ⟨i, i', hne, h8, h9⟩
    rw [h1, mem_symmDiff, hcase hd h8, hcase hd h8, hcase hd' h9, mem_symmDiff]
    by_cases i ∈ X <;> by_cases i ∈ Δ <;> simp_all
  · refine iff_of_false (fun h ↦ ?_) fun h ↦ hj (h2.mpr h).2
    obtain ⟨i, -, h⟩ := mem_iUnion₂.mp h
    exact hj h.2.2.1

/-- **The killing step.** If no relation `follow` induces `Φ` on the subsets of `E` in the ground
model, then one of the generic sets `Z` of the extension is such that `Φ (Z ∩ E)` differs in
infinitely many points of `Φ E` from the value of the name at every finite change of `Z`. -/
theorem exists_generic_forall_not_almostEq {Y : Name} {Φ : Set ℕ → Set ℕ} {R S : Set (Set ℕ)}
    {𝓓 : Set (Set Cond)} {𝓠 : Set (Set (Fin 4 → Cond))} (hg : Ground T E Y Φ R 𝓓 𝓠)
    (hΦ : PartialAut Φ S) (hRS : R ⊆ S) {X : Set ℕ}
    (hX : ∀ D ∈ 𝓓, IsDense (towerPoset T) D → ∃ p ∈ D, Fits p X)
    (hZ : ∀ Δ ∈ R, Δ ⊆ E → ∃ Z : Fin 4 → Set ℕ, Z 0 = symmDiff X Δ ∧ GenericTuple T E 𝓠 Y Z ∧
      ∀ k, Z k ∈ S)
    (hE : ¬ ∃ ρ : Set ℕ, ρ.Finite ∧ ∃ p ∈ towerPoset T, ∃ m,
      (∀ i, (follow T E (Φ E) (Y.shift ρ) p m i).Finite) ∧
      Pairwise (Function.onFun Disjoint (follow T E (Φ E) (Y.shift ρ) p m)) ∧
      ∀ Δ ∈ R, Δ ⊆ E → addMap (follow T E (Φ E) (Y.shift ρ) p m) Δ =* Φ Δ) :
    ∃ Z : Fin 4 → Set ℕ, GenericTuple T E 𝓠 Y Z ∧ ∃ k, Z k ∈ S ∧ ∀ ρ : Set ℕ, ρ.Finite →
      ¬ Φ (Z k ∩ E) =* Y.val (towerPoset T) (symmDiff (Z k) ρ) ∩ Φ E := by
  by_contra! h
  refine hE (exists_inducing_relation hg hΦ hRS hX fun Δ hΔ hΔE ↦ ?_)
  obtain ⟨Z, h1, h2, h3⟩ := hZ Δ hΔ hΔE
  exact ⟨Z, h1, h2, h3, fun k ↦ h Z h2 k (h3 k)⟩

/-- **Later conditions.** Let `X` be a generic set such that `A` differs in infinitely many points
of `e` from the value of the name at every finite change of `X`. Continue the tower by a pair `b`
above all its members which agrees with `X`. Then the conditions of the longer tower which extend a
condition of the old one deciding a number `j ≥ m` of `e` differently from `A` are dense. -/
theorem exists_extension_deciding_wrongly {Y : Name} {X A e : Set ℕ} {b : Cond}
    (hT : IsTower T) (hT' : IsTower (insert b T)) (hX : Codes X T)
    (hY : Y.Coherent (towerPoset T))
    (hd : ∀ X', (symmDiff X X').Finite → Y.Decided (towerPoset T) X')
    (hbX : ∀ᶠ n in atTop, n ∈ b.1 → (n ∈ X ↔ n ∈ b.2))
    (hA : ∀ ρ : Set ℕ, ρ.Finite →
      ¬ A =* Y.val (towerPoset T) (symmDiff X ρ) ∩ e) (hAe : A ⊆ e)
    {s : Cond} (hs : s ∈ towerPoset (insert b T)) (m : ℕ) :
    ∃ t ∈ towerPoset (insert b T), Extends t s ∧ ∃ j ∈ e, m ≤ j ∧
      ∃ q ∈ towerPoset T, Extends t q ∧ ((Y.yes q j ∧ j ∉ A) ∨ (Y.no q j ∧ j ∈ A)) := by
  have hc : Codes X (insert b T) := by
    rintro t (rfl | ht)
    exacts [hbX, hX t ht]
  obtain ⟨X', h1, h2⟩ := hc.exists_change (p := (∅, ∅)) hs (fun _ h ↦ h.elim)
    ⟨empty_subset _, fun _ h ↦ h.elim⟩
  have h3 := hA _ h1.1
  rw [symmDiff_symmDiff_cancel_left, almostEq_iff_eventually, not_eventually,
    frequently_atTop] at h3
  obtain ⟨j, hj, h3⟩ := h3 m
  have hje : j ∈ e := by
    by_contra h
    exact h3 (iff_of_false (fun h' ↦ h (hAe h')) fun h' ↦ h h'.2)
  obtain ⟨q, hq, hqX, hqj⟩ := hd X' h1.1 j
  have hq' : IsDom (insert b T) q.1 := by
    obtain ⟨t, ht, h⟩ := isDom_of_mem hq
    exact ⟨t, .inr ht, h⟩
  refine ⟨_, (hc.congr h1.1).res_mem (hT'.isDom_union (isDom_of_mem hs) hq'),
    extends_res h2 subset_union_left, j, hje, hj, q, hq, extends_res hqX subset_union_right, ?_⟩
  simp only [mem_inter_iff, hje, and_true] at h3
  rcases mem_val_iff hT (hX.congr h1.1) hY hq hqX hqj with ⟨h4, h5⟩ | ⟨h4, h5⟩
  · exact .inl ⟨h5, fun h ↦ h3 (iff_of_true h h4)⟩
  · exact .inr ⟨h5, by_contra fun h ↦ h3 (iff_of_false h h4)⟩

end TopologyByExample.TrivialAutomorphisms
