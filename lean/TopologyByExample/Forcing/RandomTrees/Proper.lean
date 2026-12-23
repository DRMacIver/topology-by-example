/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Lift
public import TopologyByExample.Forcing.TreePoset.Properness
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Total properness and the isomorphism condition

Let `h` be an isomorphism of countable elementary submodels which fixes the set of conditions. Below
each condition of the first submodel there is a descending sequence in the submodel which meets all
its dense sets, and a condition below all members of the sequence and all their images.

The sequence is built together with a finite set of good ideals and a finite set of points. From the
stage at which an ideal enters the first set, all new points at this coordinate are taken from a set
fixed in advance, which belongs to the ideal and to its image, without the points in the second set.
When a promise is visited, the finite set of points is increased so that the promise and its image
keep their room for good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K K₁ K₂ h i L P J W C R F I Y x y z s s' p A E S : ZFSet.{u}}

/-- One step of the construction, for the element `z` of the submodel, in terms of the components of
the stages. -/
private def Next' (P J W C R L i h z x S A E x' S' A' E' : ZFSet.{u}) : Prop :=
  CondLe (ZFSet.pair x' S') (ZFSet.pair x S) ∧ A ⊆ A' ∧ E ⊆ E' ∧
    ((∀ b ∈ z, b ∈ P) → (∀ a ∈ P, ∃ b ∈ z, CondLe b a) → ZFSet.pair x' S' ∈ z) ∧
      (z ∈ J → z ∈ A') ∧
        (∀ I ∈ A, ∀ a ∈ W, ZFSet.pair I a ∈ x' → ZFSet.pair I a ∈ x ∨
          ZFSet.pair I a ∈ L ∧ ZFSet.pair I a ∉ E) ∧
            (z ∈ S → ∃ F Y, z = ZFSet.pair F Y ∧ F ⊆ A' ∧ Safe W C R L i F Y x' E' ∧
              Safe W C R L h F Y x' E')

/-- One step of the construction, for the element `z` of the submodel. -/
private def Next (P J W C R L i h z s s' : ZFSet.{u}) : Prop :=
  ∃ p c, s = ZFSet.pair p c ∧ ∃ A E, c = ZFSet.pair A E ∧ ∃ x S, p = ZFSet.pair x S ∧
    ∃ p' c', s' = ZFSet.pair p' c' ∧ ∃ A' E', c' = ZFSet.pair A' E' ∧ ∃ x' S',
      p' = ZFSet.pair x' S' ∧ CondLe p' p ∧ A ⊆ A' ∧ E ⊆ E' ∧
        ((∀ b ∈ z, b ∈ P) → (∀ a ∈ P, ∃ b ∈ z, CondLe b a) → p' ∈ z) ∧ (z ∈ J → z ∈ A') ∧
          (∀ I ∈ A, ∀ a ∈ W, ZFSet.pair I a ∈ x' → ZFSet.pair I a ∈ x ∨
            ZFSet.pair I a ∈ L ∧ ZFSet.pair I a ∉ E) ∧
              (z ∈ S → ∃ F Y, z = ZFSet.pair F Y ∧ F ⊆ A' ∧ Safe W C R L i F Y x' E' ∧
                Safe W C R L h F Y x' E')

private theorem Next.components {x' S' A' E' : ZFSet.{u}}
    (hn : Next P J W C R L i h z (ZFSet.pair (ZFSet.pair x S) (ZFSet.pair A E))
      (ZFSet.pair (ZFSet.pair x' S') (ZFSet.pair A' E'))) :
    Next' P J W C R L i h z x S A E x' S' A' E' := by
  obtain ⟨p, c, he, A₀, E₀, rfl, x₀, S₀, rfl, p₁, c₁, he₁, A₁, E₁, rfl, x₁, S₁, rfl, hn⟩ := hn
  obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact hn

private theorem pureDelta0_next : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Next (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 0) (ρ 1) (ρ 2)) :=
  (PureDelta0.bex_pair 1 (.bex_pair 0 (.bex_pair 3 (.bex_pair 8 (.bex_pair 0 (.bex_pair 3
    ((pureDelta0_condLe 5 11).and ((PureDelta0.subset 9 3).and ((PureDelta0.subset 8 2).and
      (((PureDelta0.ball 12 (.mem 0 16)).imp ((PureDelta0.ball 15 (.bex 13
        (pureDelta0_condLe 0 1))).imp (.mem 5 12))).and (((PureDelta0.mem 12 16).imp
          (.mem 12 3)).and ((PureDelta0.ball 9 (.ball 18 ((PureDelta0.pair_mem 1 0 3).imp
            ((PureDelta0.pair_mem 1 0 9).or ((PureDelta0.pair_mem 1 0 22).and
              (PureDelta0.pair_mem 1 0 10).not))))).and ((PureDelta0.mem 12 6).imp (.bex_pair 12
                ((PureDelta0.subset 1 5).and ((pureDelta0_safe 19 20 21 22 23 1 0 3 4).and
                  (pureDelta0_safe 19 20 21 22 24 1 0 3 4))))))))))))))))).of_iff fun _ ↦ Iff.rfl

variable (V) in
/-- The stages: a condition of the submodel, a finite set of good ideals of the submodel and a
finite set of points. -/
private def stages (K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (idealConds V ∩ K) (ZFSet.prod (b3FinSubsetsIn V (K ∩ goods V))
    (b3FinSubsetsIn V (points V)))

private theorem mem_stages (hK : K ∈ V) : ZFSet.pair p (ZFSet.pair A E) ∈ stages V K ↔
    (p ∈ idealConds V ∧ p ∈ K) ∧ (A ⊆ K ∩ goods V ∧ Set.Finite {I | I ∈ A}) ∧
      E ⊆ points V ∧ Set.Finite {b | b ∈ E} := by
  rw [stages, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_inter,
    mem_finSubsetsIn_iff (inter_mem hK goods_mem), mem_finSubsetsIn_iff points_mem]

private theorem stages_mem (hK : K ∈ V) : stages V K ∈ V :=
  prod_mem (inter_mem idealConds_mem hK) (prod_mem
    (b3FinSubsetsIn_mem (inter_mem hK goods_mem)) (b3FinSubsetsIn_mem points_mem))

private theorem exists_of_mem_stages (hs : s ∈ stages V K) :
    ∃ x S A E, s = ZFSet.pair (ZFSet.pair x S) (ZFSet.pair A E) := by
  obtain ⟨p, hp, c, hc, rfl⟩ := ZFSet.mem_prod.mp hs
  obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds (ZFSet.mem_inter.mp hp).1
  obtain ⟨A, -, E, -, rfl⟩ := ZFSet.mem_prod.mp hc
  exact ⟨x, S, A, E, rfl⟩

private theorem next_total (H : IsoPair V θ K₁ K₂ h) (Hi : IsoPair V θ K₁ K₁ i)
    (hi : ∀ x ∈ K₁, apply i x = x) (hP : idealConds V ∈ K₁)
    (hh : apply h (idealConds V) = idealConds V) {k : ZFSet.{u} → ZFSet.{u}}
    (hL : IsBound V K₁ h L k) (hz : z ∈ K₁) (hs : s ∈ stages V K₁) :
    ∃ s' ∈ stages V K₁, Next (idealConds V) (goods V) (aleph1In V) (ctbl V (points V))
      (b3FinSubsetsIn V (points V)) L i h z s s' := by
  have hK := H.model₁
  have hKV := H.left.1
  obtain ⟨x, S, A, E, rfl⟩ := exists_of_mem_stages hs
  obtain ⟨⟨hp, hpK⟩, ⟨hA, hAf⟩, hE, hEf⟩ := (mem_stages hKV).mp hs
  have hAK : A ⊆ K₁ := fun I hI ↦ (ZFSet.mem_inter.mp (hA hI)).1
  have hAJ : A ⊆ goods V := fun I hI ↦ (ZFSet.mem_inter.mp (hA hI)).2
  -- a dense set is met
  obtain ⟨x', S', hq, hqK, hle, hd, hnew⟩ : ∃ x' S', ZFSet.pair x' S' ∈ idealConds V ∧
      ZFSet.pair x' S' ∈ K₁ ∧ CondLe (ZFSet.pair x' S') (ZFSet.pair x S) ∧
      ((∀ b ∈ z, b ∈ idealConds V) → (∀ a ∈ idealConds V, ∃ b ∈ z, CondLe b a) →
        ZFSet.pair x' S' ∈ z) ∧ ∀ I ∈ A, ∀ a ∈ aleph1In V, ZFSet.pair I a ∈ x' →
          ZFSet.pair I a ∈ x ∨ ZFSet.pair I a ∈ L ∧ ZFSet.pair I a ∉ E := by
    by_cases hD : (∀ b ∈ z, b ∈ idealConds V) ∧ ∀ a ∈ idealConds V, ∃ b ∈ z, CondLe b a
    · obtain ⟨x', S', hqD, hqK, hle, hn⟩ := exists_step hK hP hp hpK hz (fun a ha ↦ by
          obtain ⟨b, hb, hba⟩ := hD.2 a ha
          exact ⟨b, hb, idealPoset_le_iff.mpr ⟨hD.1 b hb, ha, hba⟩⟩) hAJ hAf
        (hK.finite_mem hP hAf hAK) fun w hw hwK ↦ hL.almost hK hAJ hAf hAK hEf hw hwK
      exact ⟨x', S', hD.1 _ hqD, hqK, hle, fun _ _ ↦ hqD, fun I hI a ha hm ↦
        (hn I hI a ha hm).imp_right fun h ↦ ZFSet.mem_sep.mp h⟩
    · exact ⟨x, S, hp, hpK, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩,
        fun h₁ h₂ ↦ (hD ⟨h₁, h₂⟩).elim, fun _ _ _ _ h ↦ .inl h⟩
  -- a promise is made safe
  obtain ⟨A₁, E₁, hA₁, hA₁f, hE₁, hE₁f, hAA, hEE, hsafe⟩ : ∃ A₁ E₁ : ZFSet.{u},
      A₁ ⊆ K₁ ∩ goods V ∧ Set.Finite {I | I ∈ A₁} ∧ E₁ ⊆ points V ∧ Set.Finite {b | b ∈ E₁} ∧
      A ⊆ A₁ ∧ E ⊆ E₁ ∧ (z ∈ S → ∃ F Y, z = ZFSet.pair F Y ∧ F ⊆ A₁ ∧
        Safe (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) L i F Y x' E₁ ∧
        Safe (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) L h F Y x' E₁) := by
    by_cases hzS : z ∈ S
    · have hzS' := (condLe_pair.mp hle).2 hzS
      obtain ⟨F, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp ((mem_idealConds.mp hp).2.1.2.1 hzS)
      obtain ⟨⟨hF, hf⟩, -⟩ := promise_of_mem hp hzS
      have hFs := (map_finite H hP hh hF hf (hK.unpair hz).1).1
      obtain ⟨e₁, he₁, h₁⟩ := exists_safe Hi hP (hi _ hP)
        (fun I hI hIK ↦ (hi I hIK).symm ▸ hL.mem I hI hIK) hL.iff hq hqK hzS'
      obtain ⟨e₂, he₂, h₂⟩ := exists_safe H hP hh hL.image hL.iff hq hqK hzS'
      obtain ⟨he₁, he₁f⟩ := (mem_finSubsetsIn_iff points_mem).mp he₁
      obtain ⟨he₂, he₂f⟩ := (mem_finSubsetsIn_iff points_mem).mp he₂
      refine ⟨A ∪ F, E ∪ (e₁ ∪ e₂), fun I hI ↦ ?_, finite_union hAf hf, fun b hb ↦ ?_,
        finite_union hEf (finite_union he₁f he₂f), fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ ↦ ⟨F, Y, rfl,
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h), h₁ _ fun _ h ↦ ?_, h₂ _ fun _ h ↦ ?_⟩⟩
      · exact (ZFSet.mem_union.mp hI).elim (fun h ↦ hA h) fun h ↦
          ZFSet.mem_inter.mpr ⟨hFs h, hF h⟩
      · rcases ZFSet.mem_union.mp hb with h | h
        · exact hE h
        · exact (ZFSet.mem_union.mp h).elim (fun h ↦ he₁ h) fun h ↦ he₂ h
      · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))
      · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))
    · exact ⟨A, E, hA, hAf, hE, hEf, fun _ h ↦ h, fun _ h ↦ h, fun h ↦ (hzS h).elim⟩
  -- a good ideal enters
  obtain ⟨A₂, hA₂, hA₂f, hAA', hzA⟩ : ∃ A₂ : ZFSet.{u}, A₂ ⊆ K₁ ∩ goods V ∧
      Set.Finite {I | I ∈ A₂} ∧ A₁ ⊆ A₂ ∧ (z ∈ goods V → z ∈ A₂) := by
    by_cases hzJ : z ∈ goods V
    · refine ⟨insert z A₁, fun I hI ↦ ?_, finite_insert hA₁f,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ ↦ ZFSet.mem_insert _ _⟩
      rcases ZFSet.mem_insert_iff.mp hI with rfl | hI
      exacts [ZFSet.mem_inter.mpr ⟨hz, hzJ⟩, hA₁ hI]
    · exact ⟨A₁, hA₁, hA₁f, fun _ h ↦ h, fun h ↦ (hzJ h).elim⟩
  refine ⟨ZFSet.pair (ZFSet.pair x' S') (ZFSet.pair A₂ E₁), (mem_stages hKV).mpr
    ⟨⟨hq, hqK⟩, ⟨hA₂, hA₂f⟩, hE₁, hE₁f⟩, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
      _, _, rfl, hle, fun _ h ↦ hAA' (hAA h), hEE, hd, hzA, hnew, fun hzS ↦ ?_⟩
  obtain ⟨F, Y, he, hF, h₁, h₂⟩ := hsafe hzS
  exact ⟨F, Y, he, fun _ h ↦ hAA' (hF h), h₁, h₂⟩

/-- Good ideals of the submodel with the same image under the identity or the isomorphism are
equal. -/
private theorem good_inj (H : IsoPair V θ K₁ K₂ h) (hi : ∀ x ∈ K₁, apply i x = x)
    (hI : I ∈ goods V) (hIK : I ∈ K₁) (hJ : J ∈ goods V) (hJK : J ∈ K₁) {j j' : ZFSet.{u}}
    (hj : j = i ∨ j = h) (hj' : j' = i ∨ j' = h) (he : apply j I = apply j' J) : I = J := by
  rcases hj with rfl | rfl <;> rcases hj' with rfl | rfl
  · rwa [hi I hIK, hi J hJK] at he
  · rw [hi I hIK] at he
    exact (good_eq H hJ hJK hI hIK he.symm).symm
  · rw [hi J hJK] at he
    exact good_eq H hI hIK hJ hJK he
  · exact H.inj hIK hJK he

/-- **Total properness together with the isomorphism condition.** Below every condition `p` of
`K₁` there are a descending sequence in `K₁` meeting all dense sets of `K₁` and a condition `q`
below all members of the sequence and all their images. -/
theorem exists_ideal_master (H : IsoPair V θ K₁ K₂ h) (hP : idealConds V ∈ K₁)
    (hh : apply h (idealConds V) = idealConds V) (hp : p ∈ idealConds V) (hpK : p ∈ K₁) :
    ∃ r : ℕ → ZFSet.{u}, r 0 = p ∧ (∀ n, r n ∈ K₁ ∧ (idealPoset V).Le (r (n + 1)) (r n)) ∧
      (∀ D ∈ K₁, D ⊆ idealConds V → (idealPoset V).IsDense D → ∃ n, r n ∈ D) ∧
      ∃ q, ∀ n, (idealPoset V).Le q (r n) ∧ (idealPoset V).Le q (apply h (r n)) := by
  obtain ⟨i, Hi, hi⟩ := IsoPair.refl H.mem H.regular H.large H.left
  have hiP := hi _ hP
  have hK := H.model₁
  have hKV := H.left.1
  have hKV' := H.right.1
  obtain ⟨L, hLV, k, hL⟩ := exists_isBound H hP hh
  have h0 : ZFSet.pair p (ZFSet.pair ∅ ∅) ∈ stages V K₁ := (mem_stages hKV).mpr
    ⟨⟨hp, hpK⟩, ⟨ZFSet.empty_subset _, by simp⟩, ZFSet.empty_subset _, by simp⟩
  obtain ⟨f, hf, hfA, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run (stages_mem hKV) h0 hKV
    H.left.2.1 hpK ((pureDelta0_next.toDefinable3 (M := V) [idealConds V, goods V, aleph1In V,
      ctbl V (points V), b3FinSubsetsIn V (points V), L, i, h] (by
        simp [idealConds_mem, goods_mem, aleph1In_mem, ctbl_mem points_mem,
          b3FinSubsetsIn_mem points_mem, hLV, Hi.map_mem, H.map_mem])).of_iff fun _ _ ↦ Iff.rfl)
    fun z hz s hs ↦ next_total H Hi hi hP hh hL hz hs
  choose x S A E hs using fun n ↦ exists_of_mem_stages (hsA n)
  have hst (n) := (mem_stages hKV).mp (hs n ▸ hsA n)
  have hstep (n) : Next' (idealConds V) (goods V) (aleph1In V) (ctbl V (points V))
      (b3FinSubsetsIn V (points V)) L i h (v n) (x n) (S n) (A n) (E n) (x (n + 1)) (S (n + 1))
        (A (n + 1)) (E (n + 1)) := Next.components (hs n ▸ hs (n + 1) ▸ hsR n)
  have mono {T : ℕ → ZFSet.{u}} (hT : ∀ n, T n ⊆ T (n + 1)) {m n : ℕ} (hmn : m ≤ n) :
      T m ⊆ T n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ hT n (ih h)
  have hxm {m n : ℕ} (hmn : m ≤ n) : x m ⊆ x n := mono (fun n ↦ (condLe_pair.mp (hstep n).1).1) hmn
  have hSm {m n : ℕ} (hmn : m ≤ n) : S m ⊆ S n := mono (fun n ↦ (condLe_pair.mp (hstep n).1).2) hmn
  have hAm {m n : ℕ} (hmn : m ≤ n) : A m ⊆ A n := mono (fun n ↦ (hstep n).2.1) hmn
  have hEm {m n : ℕ} (hmn : m ≤ n) : E m ⊆ E n := mono (fun n ↦ (hstep n).2.2.1) hmn
  -- new points at old coordinates are in the bounds
  have hnew {m : ℕ} {I : ZFSet.{u}} (hI : I ∈ A m) {a : ZFSet.{u}} (ha : a ∈ aleph1In V) (n : ℕ)
      (hm : ZFSet.pair I a ∈ x n) : ZFSet.pair I a ∈ x m ∨
        ZFSet.pair I a ∈ L ∧ ZFSet.pair I a ∉ E m := by
    rcases le_total n m with hnm | hmn
    · exact .inl (hxm hnm hm)
    induction n, hmn using Nat.le_induction with
    | base => exact .inl hm
    | succ n hmn ih =>
      rcases (hstep n).2.2.2.2.2.1 I (hAm hmn hI) a ha hm with h | ⟨h, h'⟩
      exacts [ih h, .inr ⟨h, fun h ↦ h' (hEm hmn h)⟩]
  have hgood (n) := mem_idealConds.mp (hst n).1.1
  have hxK (n) : x n ∈ K₁ ∧ S n ∈ K₁ := hK.unpair (hst n).1.2
  have hxK' (n) : x n ⊆ K₁ := hK.countable_subset (hxK n).1 (hgood n).1.2.2
  have hSK' (n) : S n ⊆ K₁ := hK.countable_subset (hxK n).2 (hgood n).2.1.2.2
  -- the two maps
  have hj' (j) (hj : j = i ∨ j = h) : ∃ K, IsoPair V θ K₁ K j ∧
      apply j (idealConds V) = idealConds V ∧ (K = K₁ ∨ K = K₂) ∧
        ∀ I ∈ goods V, I ∈ K₁ → k I ∈ apply j I := by
    rcases hj with rfl | rfl
    exacts [⟨K₁, Hi, hiP, .inl rfl, fun I hI hIK ↦ (hi I hIK).symm ▸ hL.mem I hI hIK⟩,
      ⟨K₂, H, hh, .inr rfl, hL.image⟩]
  let U (T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u}) := ZFSet.sep (fun c ↦
    ∃ s ∈ ran f, ∃ p B, s = ZFSet.pair p B ∧ ∃ b G, p = ZFSet.pair b G ∧ T b G c) B
  let Q := U (fun b _ c ↦ ∃ d ∈ b, ZFSet.pair d c ∈ i ∨ ZFSet.pair d c ∈ h) (points V)
  let O := U (fun _ G c ↦ ∃ d ∈ G, ZFSet.pair d c ∈ i ∨ ZFSet.pair d c ∈ h) (promises V)
  have hQV : Q ∈ V := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ran (ρ 1), ∃ p B, x = ZFSet.pair p B ∧
        ∃ b G, p = ZFSet.pair b G ∧ ∃ d ∈ b, ZFSet.pair d (ρ 0) ∈ ρ 2 ∨
          ZFSet.pair d (ρ 0) ∈ ρ 3) :=
      .bex_ran 1 (.bex_pair 0 (.bex_pair 1 (.bex 1 ((PureDelta0.pair_mem 0 6 8).or
        (PureDelta0.pair_mem 0 6 9)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := V) [f, i, h] (by
      simp [hf, Hi.map_mem, H.map_mem])).of_iff fun _ _ ↦ Iff.rfl) points_mem
  have hOV : O ∈ V := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ran (ρ 1), ∃ p B, x = ZFSet.pair p B ∧
        ∃ b G, p = ZFSet.pair b G ∧ ∃ d ∈ G, ZFSet.pair d (ρ 0) ∈ ρ 2 ∨
          ZFSet.pair d (ρ 0) ∈ ρ 3) :=
      .bex_ran 1 (.bex_pair 0 (.bex_pair 1 (.bex 0 ((PureDelta0.pair_mem 0 6 8).or
        (PureDelta0.pair_mem 0 6 9)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := V) [f, i, h] (by
      simp [hf, Hi.map_mem, H.map_mem])).of_iff fun _ _ ↦ Iff.rfl) promises_mem
  have hpair {d c} : (ZFSet.pair d c ∈ i ∨ ZFSet.pair d c ∈ h) ↔
      ∃ j, (j = i ∨ j = h) ∧ ZFSet.pair d c ∈ j :=
    ⟨fun h ↦ h.elim (fun h ↦ ⟨_, .inl rfl, h⟩) fun h ↦ ⟨_, .inr rfl, h⟩, by
      rintro ⟨j, rfl | rfl, h⟩
      exacts [.inl h, .inr h]⟩
  -- the images of the conditions
  have himg {j n} (hj : j = i ∨ j = h) : ZFSet.pair (apply j (x n)) (apply j (S n)) ∈
      idealConds V := by
    obtain ⟨K, J, hjP, -⟩ := hj' j hj
    exact (map_idealCond J hP hjP (hst n).1.1 (hst n).1.2).2
  have hQ {c} : c ∈ Q ↔ ∃ j, (j = i ∨ j = h) ∧ ∃ n, ∃ d ∈ x n, c = apply j d := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, s, hx, p, C, rfl, b, G, rfl, d, hd, hdc⟩
      obtain ⟨n, hn⟩ := (hran _).mp hx
      rw [hs] at hn
      obtain ⟨hn, -⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨j, hj, hdc⟩ := hpair.mp hdc
      obtain ⟨K, J, -⟩ := hj' j hj
      exact ⟨j, hj, n, d, hd, (J.pair_mem_iff.mp hdc).2.symm⟩
    · rintro ⟨j, hj, n, d, hd, rfl⟩
      obtain ⟨K, J, -⟩ := hj' j hj
      exact ⟨(mem_idealConds.mp (himg hj)).1.2.1 ((J.mem_iff (hxK' n hd) (hxK n).1).mp hd), _,
        (hran _).mpr ⟨n, rfl⟩, _, _, hs n, _, _, rfl, d, hd,
        hpair.mpr ⟨j, hj, J.pair_mem (hxK' n hd)⟩⟩
  have hO {c} : c ∈ O ↔ ∃ j, (j = i ∨ j = h) ∧ ∃ n, ∃ d ∈ S n, c = apply j d := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, s, hx, p, C, rfl, b, G, rfl, d, hd, hdc⟩
      obtain ⟨n, hn⟩ := (hran _).mp hx
      rw [hs] at hn
      obtain ⟨hn, -⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨j, hj, hdc⟩ := hpair.mp hdc
      obtain ⟨K, J, -⟩ := hj' j hj
      exact ⟨j, hj, n, d, hd, (J.pair_mem_iff.mp hdc).2.symm⟩
    · rintro ⟨j, hj, n, d, hd, rfl⟩
      obtain ⟨K, J, -⟩ := hj' j hj
      exact ⟨(mem_idealConds.mp (himg hj)).2.1.2.1 ((J.mem_iff (hSK' n hd) (hxK n).2).mp hd), _,
        (hran _).mpr ⟨n, rfl⟩, _, _, hs n, _, _, rfl, d, hd,
        hpair.mpr ⟨j, hj, J.pair_mem (hSK' n hd)⟩⟩
  have hUV : K₁ ∪ K₂ ∈ V := union_mem hKV hKV'
  have hUc := isCountableIn_union hKV hKV' H.left.2.1 H.right.2.1
  have hcount {X : ZFSet.{u}} (hX : X ∈ V)
      (hs : ∀ c ∈ X, ∃ j, (j = i ∨ j = h) ∧ ∃ d ∈ K₁, c = apply j d) : IsCountableIn V X := by
    refine isCountableIn_of_subset hX hUV (fun c hc ↦ ?_) hUc
    obtain ⟨j, hj, d, hd, rfl⟩ := hs c hc
    obtain ⟨K, J, -, rfl | rfl, -⟩ := hj' j hj
    exacts [ZFSet.mem_union.mpr (.inl (J.image hd)), ZFSet.mem_union.mpr (.inr (J.image hd))]
  -- a point of the union at the image of a coordinate comes from this coordinate
  have hrep {j I a} (hj : j = i ∨ j = h) (hI : I ∈ goods V) (hIK : I ∈ K₁)
      (hm : ZFSet.pair (apply j I) a ∈ Q) : ∃ n, ZFSet.pair I a ∈ x n := by
    obtain ⟨j', hj'', n, d, hd, he⟩ := hQ.mp hm
    obtain ⟨K, J, -⟩ := hj' j' hj''
    obtain ⟨I', hI', hIK', a', -, rfl, he'⟩ := map_point J ((hgood n).1.2.1 hd) (hxK' n hd)
    obtain ⟨hII, rfl⟩ := ZFSet.pair_inj.mp (he.trans he')
    exact ⟨n, good_inj H hi hI hIK hI' hIK' hj hj'' hII ▸ hd⟩
  have hqc : ZFSet.pair Q O ∈ idealConds V := by
    refine mem_idealConds.mpr ⟨⟨hQV, ZFSet.sep_subset, hcount hQV fun c hc ↦ ?_⟩,
      ⟨hOV, ZFSet.sep_subset, hcount hOV fun c hc ↦ ?_⟩, fun I' hI' ↦ ?_, fun F' Y' ht ↦ ?_⟩
    · obtain ⟨j, hj, n, d, hd, he⟩ := hQ.mp hc
      exact ⟨j, hj, d, hxK' n hd, he⟩
    · obtain ⟨j, hj, n, d, hd, he⟩ := hO.mp hc
      exact ⟨j, hj, d, hSK' n hd, he⟩
    · by_cases hex : ∃ j, (j = i ∨ j = h) ∧ ∃ I ∈ goods V, I ∈ K₁ ∧ apply j I = I'
      · obtain ⟨j, hj, I, hI, hIK, rfl⟩ := hex
        obtain ⟨K, J, hjP, -, hk⟩ := hj' j hj
        obtain ⟨n, -, hn⟩ := hv I hIK 0
        have hIA : I ∈ A (n + 1) := hn ▸ (hstep n).2.2.2.2.1 (hn ▸ hI)
        obtain ⟨u, hu, hub⟩ := (mem_idealConds.mp (himg (n := n + 1) hj)).2.2.1 _ hI'
        refine ⟨_, (mem_goods.mp hI').1.union u hu _ (hk I hI hIK), fun a ha hm ↦
          ZFSet.mem_union.mpr ?_⟩
        obtain ⟨m, hm⟩ := hrep hj hI hIK hm
        rcases hnew hIA ha m hm with h | ⟨h, -⟩
        · refine .inl (hub a ha ?_)
          have hbK := hxK' _ h
          obtain ⟨I₁, -, -, a₁, -, he, hb⟩ := map_point J ((hgood _).1.2.1 h) hbK
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hb ▸ (J.mem_iff hbK (hxK _).1).mp h
        · exact .inr ((hL.iff I hI hIK a).mp h)
      · refine ⟨∅, (mem_goods.mp hI').1.empty_mem, fun a ha hm ↦ (hex ?_).elim⟩
        obtain ⟨j, hj, n, d, hd, he⟩ := hQ.mp hm
        obtain ⟨K, J, -⟩ := hj' j hj
        obtain ⟨I, hI, hIK, a', -, rfl, he'⟩ := map_point J ((hgood n).1.2.1 hd) (hxK' n hd)
        exact ⟨j, hj, I, hI, hIK, (ZFSet.pair_inj.mp (he.trans he')).1.symm⟩
    · obtain ⟨j, hj, m, t, htS, he⟩ := hO.mp ht
      obtain ⟨K, J, hjP, -⟩ := hj' j hj
      have htK := hSK' m htS
      obtain ⟨n, hmn, hn⟩ := hv t htK m
      obtain ⟨F, Y, he', hFA, h₁, h₂⟩ := (hstep n).2.2.2.2.2.2 (hn ▸ hSm hmn.le htS)
      obtain rfl : t = ZFSet.pair F Y := hn.symm.trans he'
      obtain ⟨hFK, hYK⟩ := hK.unpair htK
      rw [J.map_pair hFK hYK] at he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨⟨hF, hf⟩, -⟩ := promise_of_mem (hst m).1.1 htS
      have hs : Safe (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) L j F Y
          (x (n + 1)) (E (n + 1)) := by
        rcases hj with rfl | rfl
        exacts [h₁, h₂]
      obtain ⟨w, hw, hwm⟩ := hs.exists_holds J hP hjP hF hf hFK
      obtain ⟨hFs, hFm, -⟩ := map_finite J hP hjP hF hf hFK
      refine hw.mono fun b hb ↦ ?_
      obtain ⟨hb, hb'⟩ := ZFSet.mem_inter.mp hb
      obtain ⟨I', hI', a, ha, rfl⟩ := ZFSet.mem_prod.mp hb'
      obtain ⟨I, hI, rfl⟩ := (hFm I').mp hI'
      obtain ⟨l, hl⟩ := hrep hj (hF hI) (hFs hI) hb
      exact ZFSet.mem_inter.mpr ⟨hwm I hI a ha (hnew (hFA hI) ha l hl), hb'⟩
  refine ⟨fun n ↦ ZFSet.pair (x n) (S n), ?_, fun n ↦ ⟨(hst n).1.2,
    idealPoset_le_iff.mpr ⟨(hst _).1.1, (hst n).1.1, (hstep n).1⟩⟩, fun D hD hDs hd ↦ ?_,
    ZFSet.pair Q O, fun n ↦ ⟨?_, ?_⟩⟩
  · exact (ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)).1
  · obtain ⟨n, -, hn⟩ := hv D hD 0
    refine ⟨n + 1, hn ▸ (hstep n).2.2.2.1 (fun b hb ↦ hDs (hn ▸ hb)) fun a ha ↦ ?_⟩
    obtain ⟨b, hb, hba⟩ := hd a ha
    exact ⟨b, hn.symm ▸ hb, (idealPoset_le_iff.mp hba).2.2⟩
  · refine idealPoset_le_iff.mpr ⟨hqc, (hst n).1.1, condLe_pair.mpr ⟨fun d hd ↦ hQ.mpr
      ⟨i, .inl rfl, n, d, hd, (hi d (hxK' n hd)).symm⟩, fun d hd ↦ hO.mpr
      ⟨i, .inl rfl, n, d, hd, (hi d (hSK' n hd)).symm⟩⟩⟩
  · obtain ⟨he, hc⟩ := map_idealCond H hP hh (hst n).1.1 (hst n).1.2
    simp only [he]
    refine idealPoset_le_iff.mpr ⟨hqc, hc, condLe_pair.mpr ⟨fun d hd ↦ ?_, fun d hd ↦ ?_⟩⟩
    · obtain ⟨c, hc, rfl⟩ := (H.mem_image (hxK n).1 (hgood n).1.2.2).mp hd
      exact hQ.mpr ⟨h, .inr rfl, n, c, hc, rfl⟩
    · obtain ⟨c, hc, rfl⟩ := (H.mem_image (hxK n).2 (hgood n).2.1.2.2).mp hd
      exact hO.mpr ⟨h, .inr rfl, n, c, hc, rfl⟩

/-- **Total properness.** Below every condition of a countable elementary submodel there is a
condition below a whole descending generic sequence of the submodel. -/
theorem exists_ideal_total_master (hK : Model V θ K) (hP : idealConds V ∈ K)
    (hp : p ∈ idealConds V) (hpK : p ∈ K) :
    ∃ r : ℕ → ZFSet.{u}, r 0 = p ∧ (∀ n, r n ∈ K ∧ (idealPoset V).Le (r (n + 1)) (r n)) ∧
      (∀ D ∈ K, D ⊆ idealConds V → (idealPoset V).IsDense D → ∃ n, r n ∈ D) ∧
      ∃ q, ∀ n, (idealPoset V).Le q (r n) := by
  obtain ⟨i, I, hI⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  obtain ⟨r, h0, hr, hD, q, hq⟩ := exists_ideal_master I hP (hI _ hP) hp hpK
  exact ⟨r, h0, hr, hD, q, fun n ↦ (hq n).1⟩

/-- **The isomorphism condition.** For an isomorphism of countable elementary submodels fixing
the poset, some generic condition below a given one forces the isomorphism to map the generic
filter into the generic filter. -/
theorem isPicIn_idealPoset : IsPicIn V (idealPoset V) := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨r, h0, hr, hD, q, hq⟩ := exists_ideal_master H hP hhP hp hpK
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ (idealPoset V).P) (hd : (idealPoset V).IsDense D) :
      ∃ p ∈ Set.range r, p ∈ D ∧ p ∈ K₁ := by
    obtain ⟨n, hn⟩ := hD D hDK hs hd
    exact ⟨_, ⟨n, rfl⟩, hn, (hr n).1⟩
  refine ⟨q, h0 ▸ (hq 0).1, generic_of_filter (hq 0).1.mem_left hF ?_,
    moves_of_filter H hP hL hhL hF ?_ ?_⟩ <;> rintro _ ⟨n, rfl⟩
  exacts [(hq n).1, (hq n).1, (hq n).2]

/-- The poset is proper. -/
theorem isProperIn_idealPoset : IsProperIn V (idealPoset V) := isPicIn_idealPoset.proper

end TopologyByExample.Forcing.RandomTrees
