/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Fusion
import Mathlib.Order.Interval.Finset.Nat

/-!
# Total properness and the isomorphism condition

Let `h : K₁ ≅ K₂` fix the poset and let `p ∈ K₁`. Each member of `K₁` stands for a task, which can
be handled at each stage by an extension of the condition that leaves the finitely many branches of
the stage free. A run of the fusion gives a descending sequence of conditions of `K₁` below `p`
which handles all tasks. The union of these conditions and of their images under `h` is a condition.

The argument applies to each poset of conditions which is closed under the operations of the fusion.

The dense sets of `K₁` are examples of tasks. Hence the poset is totally proper: some `q ≤ p` lies
below a whole generic sequence. It also satisfies Shelah's isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K K₁ K₂ h i j T S x y z c d a b δ F p E B : ZFSet.{u}} {P : ForcingPoset V}

/-- The task `z` of the submodel can be handled at each stage without new branches. The members of
`E` are the pairs of a task and a condition handling it. -/
@[expose] def Handles (P : ForcingPoset V) (K E : ZFSet.{u}) : Prop :=
  ∀ z ∈ K, ∀ a F B, ZFSet.pair (ZFSet.pair a F) B ∈ stages P K (Model.height V K) →
    ∃ b G, ZFSet.pair (ZFSet.pair b G) B ∈ stages P K (Model.height V K) ∧
      CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ ZFSet.pair z (ZFSet.pair b G) ∈ E

/-- One step of the fusion, for the element `z` of the submodel. -/
private def Step (E δ i h z x y : ZFSet.{u}) : Prop :=
  ∃ p B, x = ZFSet.pair p B ∧ ∃ q C, y = ZFSet.pair q C ∧ CondLe q p ∧ B ⊆ C ∧
    ZFSet.pair z q ∈ E ∧
    ∃ a F, p = ZFSet.pair a F ∧ (z ∈ F → NewLift δ i z B C ∧ NewLift δ h z B C)

private theorem pureDelta0_step : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Step (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) (ρ 1) (ρ 2)) :=
  (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 4 ((pureDelta0_condLe 1 3).and
    ((PureDelta0.subset 2 0).and ((PureDelta0.pair_mem 4 1 7).and (PureDelta0.bex_pair 3
      ((PureDelta0.mem 6 0).imp ((pureDelta0_newLift 10 11 6 4 2).and
        (pureDelta0_newLift 10 12 6 4 2))))))))).of_iff fun _ ↦ Iff.rfl

private theorem step_total (hfu : Fusable P) (H : IsoPair V θ K₁ K₂ h) (I : IsoPair V θ K₁ K₁ i)
    (hP : nodes V ∈ K₁) (hh : apply h (nodes V) = nodes V) (hi : apply i (nodes V) = nodes V)
    (hE : Handles P K₁ E) (hz : z ∈ K₁) (hx : x ∈ stages P K₁ (Model.height V K₁)) :
    ∃ y ∈ stages P K₁ (Model.height V K₁), Step E (Model.height V K₁) i h z x y := by
  obtain ⟨a, F, B, rfl⟩ := exists_of_mem_stages hx
  obtain ⟨b, G, hs, hle, hd⟩ := hE z hz a F B hx
  by_cases hzF : z ∈ F
  · have hzG := (condLe_pair.mp hle).2 hzF
    obtain ⟨C, hC, hBC, hl⟩ := hfu.exists_lift_step I hP hi hs hzG
    obtain ⟨D, hD, hCD, hl'⟩ := hfu.exists_lift_step H hP hh hC hzG
    exact ⟨_, hD, _, _, rfl, _, _, rfl, hle, fun _ h ↦ hCD (hBC h), hd, a, F, rfl,
      fun _ ↦ ⟨hl.mono (fun _ h ↦ h) hCD, hl'.mono hBC fun _ h ↦ h⟩⟩
  · exact ⟨_, hs, _, _, rfl, _, _, rfl, hle, fun _ h ↦ h, hd, a, F, rfl, fun h ↦ (hzF h).elim⟩

/-- Trees of the submodel with the same image under the identity or the isomorphism are equal. -/
theorem tree_inj (H : IsoPair V θ K₁ K₂ h) (hI : ∀ x ∈ K₁, apply i x = x)
    (hT : T ∈ trees V) (hTK : T ∈ K₁) (hS : S ∈ trees V) (hSK : S ∈ K₁) {j j' : ZFSet.{u}}
    (hj : j = i ∨ j = h) (hj' : j' = i ∨ j' = h) (he : apply j T = apply j' S) : T = S := by
  rcases hj with rfl | rfl <;> rcases hj' with rfl | rfl
  · rwa [hI T hTK, hI S hSK] at he
  · rw [hI T hTK] at he
    exact (tree_eq H hT hTK hS hSK he).symm
  · rw [hI S hSK] at he
    exact tree_eq H hS hSK hT hTK he.symm
  · exact H.inj hTK hSK he

/-- Infinitely many sets, each disjoint from the images of the earlier branches, cannot all meet
a given finite set. -/
theorem exists_avoid {B v : ℕ → ZFSet.{u}} (hB : ∀ {m n}, m ≤ n → B m ⊆ B n)
    {Y W E : ZFSet.{u}} {n₀ : ℕ} (hv : ∀ N, ∃ n > N, v n = Y)
    (hN : ∀ n, n₀ ≤ n → v n = Y → ∃ s, ZFSet.pair δ s ∈ W ∧
      ∀ c ∈ s, (∃ d ∈ B (n + 1), Lift j d c) ∧ ∀ d ∈ B n, ¬ Lift j d c)
    (hE : Set.Finite {x | x ∈ E}) :
    ∃ n s, ZFSet.pair δ s ∈ W ∧ (∀ c ∈ s, ∃ d ∈ B (n + 1), Lift j d c) ∧ ∀ c ∈ s, c ∉ E := by
  by_contra hno
  push Not at hno
  have hc (n : {n // n₀ ≤ n ∧ v n = Y}) : ∃ c ∈ E, (∃ d ∈ B (n + 1), Lift j d c) ∧
      ∀ d ∈ B n, ¬ Lift j d c := by
    obtain ⟨s, hs, hsl⟩ := hN n n.property.1 n.property.2
    obtain ⟨c, hc, hcE⟩ := hno n s hs fun c hc ↦ (hsl c hc).1
    exact ⟨c, hcE, hsl c hc⟩
  choose c hcE hcl hcn using hc
  have hlt {m n} (hmn : m.val < n.val) : c m ≠ c n := fun he ↦ by
    obtain ⟨d, hd, hdc⟩ := hcl m
    exact hcn n d (hB hmn hd) (he ▸ hdc)
  have hinj : Function.Injective c := fun m n he ↦ by
    rcases lt_trichotomy m.val n.val with h | h | h
    exacts [(hlt h he).elim, Subtype.ext h, (hlt h he.symm).elim]
  have hinf : Set.Infinite {n | n₀ ≤ n ∧ v n = Y} :=
    Set.infinite_of_forall_exists_gt fun N ↦ by
      obtain ⟨n, hn, hvn⟩ := hv (max N n₀)
      exact ⟨n, ⟨(le_max_right N n₀).trans hn.le, hvn⟩, (le_max_left N n₀).trans_lt hn⟩
  have : Infinite {n // n₀ ≤ n ∧ v n = Y} := hinf.to_subtype
  exact Set.infinite_of_injective_forall_mem hinj hcE hE

/-- **Fusion with tasks.** Below every condition `p` of `K₁` there are a descending sequence in `K₁`
handling all tasks and a condition `q` below all members of the sequence and all their images. -/
theorem Fusable.exists_master_of_handles (hfu : Fusable P) (H : IsoPair V θ K₁ K₂ h)
    (hP : nodes V ∈ K₁) (hh : apply h (nodes V) = nodes V) (hEV : E ∈ V) (hE : Handles P K₁ E)
    (hp : p ∈ P.P) (hpK : p ∈ K₁) :
    ∃ r : ℕ → ZFSet.{u}, r 0 = p ∧ (∀ n, r n ∈ K₁ ∧ P.Le (r (n + 1)) (r n)) ∧
      (∀ z ∈ K₁, ∃ n, ZFSet.pair z (r n) ∈ E) ∧
      ∃ q, ∀ n, P.Le q (r n) ∧ P.Le q (apply h (r n)) := by
  obtain ⟨i, I, hI⟩ := IsoPair.refl H.mem H.regular H.large H.left
  have hi := hI _ hP
  have hK := H.model₁
  have hKV := H.left.1
  have hKV' := H.right.1
  set δ := Model.height V K₁ with hδ
  have hδ1 : δ ∈ aleph1In V := hK.height_mem
  have hδV := trans aleph1In_mem hδ1
  obtain ⟨a₀, F₀, rfl⟩ := exists_of_mem_conds (hfu.subset hp)
  have h0 : ZFSet.pair (ZFSet.pair a₀ F₀) ∅ ∈ stages P K₁ δ :=
    (mem_stages hKV).mpr ⟨⟨hp, hpK⟩, ⟨ZFSet.empty_subset _, by simp⟩,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨f, hf, hfA, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run (stages_mem hKV hδV) h0 hKV
    H.left.2.1 hpK ((pureDelta0_step.toDefinable3 (M := V) [E, δ, i, h] (by
      simp [hEV, hδV, I.map_mem, H.map_mem])).of_iff fun _ _ ↦ Iff.rfl)
    fun z hz x hx ↦ step_total hfu H I hP hh hi hE hz hx
  choose a F B hs using fun n ↦ exists_of_mem_stages (hsA n)
  have hst (n) := (mem_stages hKV).mp (hs n ▸ hsA n)
  have hstep (n) : CondLe (ZFSet.pair (a (n + 1)) (F (n + 1))) (ZFSet.pair (a n) (F n)) ∧
      B n ⊆ B (n + 1) ∧ ZFSet.pair (v n) (ZFSet.pair (a (n + 1)) (F (n + 1))) ∈ E ∧
      (v n ∈ F n → NewLift δ i (v n) (B n) (B (n + 1)) ∧
        NewLift δ h (v n) (B n) (B (n + 1))) := by
    obtain ⟨p, B', he, q, C, he', hle, hBC, hd, a', F', hp', hl⟩ := hsR n
    rw [hs] at he he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨hle, hBC, hd, hl⟩
  have ham {m n : ℕ} (hmn : m ≤ n) : a m ⊆ a n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (condLe_pair.mp (hstep n).1).1 (ih h)
  have hFm {m n : ℕ} (hmn : m ≤ n) : F m ⊆ F n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (condLe_pair.mp (hstep n).1).2 (ih h)
  have hBm {m n : ℕ} (hmn : m ≤ n) : B m ⊆ B n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hstep n).2.1 (ih h)
  have hgood (n) := pair_mem_conds.mp (hfu.subset (hst n).1.1)
  have haK (n) : a n ∈ K₁ ∧ F n ∈ K₁ := hK.unpair (hst n).1.2
  have haK' (n) : a n ⊆ K₁ := hK.countable_subset (haK n).1 (hgood n).1.2.2
  have hFK' (n) : F n ⊆ K₁ := hK.countable_subset (haK n).2 (hgood n).2.1.2.2
  -- the two maps
  have hJ (j) (hj : j = i ∨ j = h) : ∃ K, IsoPair V θ K₁ K j ∧ apply j (nodes V) = nodes V ∧
      K ∈ V ∧ (K = K₁ ∨ K = K₂) := by
    rcases hj with rfl | rfl
    exacts [⟨K₁, I, hi, hKV, .inl rfl⟩, ⟨K₂, H, hh, hKV', .inr rfl⟩]
  let Q := ZFSet.sep (fun c ↦ ∃ x ∈ ran f, ∃ p B, x = ZFSet.pair p B ∧ ∃ b G,
    p = ZFSet.pair b G ∧ ∃ d ∈ b, ZFSet.pair d c ∈ i ∨ ZFSet.pair d c ∈ h) (nodes V)
  let O := ZFSet.sep (fun c ↦ ∃ x ∈ ran f, ∃ p B, x = ZFSet.pair p B ∧ ∃ b G,
    p = ZFSet.pair b G ∧ ∃ d ∈ G, ZFSet.pair d c ∈ i ∨ ZFSet.pair d c ∈ h) (proms V)
  have hQV : Q ∈ V := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ran (ρ 1), ∃ p B, x = ZFSet.pair p B ∧
        ∃ b G, p = ZFSet.pair b G ∧ ∃ d ∈ b, ZFSet.pair d (ρ 0) ∈ ρ 2 ∨
          ZFSet.pair d (ρ 0) ∈ ρ 3) :=
      .bex_ran 1 (.bex_pair 0 (.bex_pair 1 (.bex 1 ((PureDelta0.pair_mem 0 6 8).or
        (PureDelta0.pair_mem 0 6 9)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := V) [f, i, h] (by
      simp [hf, I.map_mem, H.map_mem])).of_iff fun _ _ ↦ Iff.rfl) nodes_mem
  have hOV : O ∈ V := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ran (ρ 1), ∃ p B, x = ZFSet.pair p B ∧
        ∃ b G, p = ZFSet.pair b G ∧ ∃ d ∈ G, ZFSet.pair d (ρ 0) ∈ ρ 2 ∨
          ZFSet.pair d (ρ 0) ∈ ρ 3) :=
      .bex_ran 1 (.bex_pair 0 (.bex_pair 1 (.bex 0 ((PureDelta0.pair_mem 0 6 8).or
        (PureDelta0.pair_mem 0 6 9)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := V) [f, i, h] (by
      simp [hf, I.map_mem, H.map_mem])).of_iff fun _ _ ↦ Iff.rfl) proms_mem
  have hpair {d c} : (ZFSet.pair d c ∈ i ∨ ZFSet.pair d c ∈ h) ↔
      ∃ j, (j = i ∨ j = h) ∧ ZFSet.pair d c ∈ j :=
    ⟨fun h ↦ h.elim (fun h ↦ ⟨_, .inl rfl, h⟩) fun h ↦ ⟨_, .inr rfl, h⟩, by
      rintro ⟨j, rfl | rfl, h⟩
      exacts [.inl h, .inr h]⟩
  have hQ {c} : c ∈ Q ↔ ∃ j, (j = i ∨ j = h) ∧ ∃ n, ∃ d ∈ a n, c = apply j d := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, p, C, rfl, b, G, rfl, d, hd, hdc⟩
      obtain ⟨n, hn⟩ := (hran _).mp hx
      rw [hs] at hn
      obtain ⟨hn, -⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨j, hj, hdc⟩ := hpair.mp hdc
      obtain ⟨K, J, -⟩ := hJ j hj
      exact ⟨j, hj, n, d, hd, (J.pair_mem_iff.mp hdc).2.symm⟩
    · rintro ⟨j, hj, n, d, hd, rfl⟩
      obtain ⟨K, J, hjP, -⟩ := hJ j hj
      exact ⟨(map_nodes_iff J hP hjP (haK' n hd)).mp ((hgood n).1.2.1 hd), _,
        (hran _).mpr ⟨n, rfl⟩, _, _, hs n, _, _, rfl, d, hd,
        hpair.mpr ⟨j, hj, J.pair_mem (haK' n hd)⟩⟩
  have hO {Z} : Z ∈ O ↔ ∃ j, (j = i ∨ j = h) ∧ ∃ n, ∃ Y ∈ F n, Z = apply j Y := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, p, C, rfl, b, G, rfl, d, hd, hdc⟩
      obtain ⟨n, hn⟩ := (hran _).mp hx
      rw [hs] at hn
      obtain ⟨hn, -⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp hn
      obtain ⟨j, hj, hdc⟩ := hpair.mp hdc
      obtain ⟨K, J, -⟩ := hJ j hj
      exact ⟨j, hj, n, d, hd, (J.pair_mem_iff.mp hdc).2.symm⟩
    · rintro ⟨j, hj, n, d, hd, rfl⟩
      obtain ⟨K, J, hjP, -⟩ := hJ j hj
      have hm := map_promise J hP hjP ((hgood n).2.1.2.1 hd) (hFK' n hd)
      exact ⟨hm, _, (hran _).mpr ⟨n, rfl⟩, _, _, hs n, _, _, rfl, d, hd,
        hpair.mpr ⟨j, hj, J.pair_mem (hFK' n hd)⟩⟩
  have hUV : K₁ ∪ K₂ ∈ V := union_mem hKV hKV'
  have hUc := isCountableIn_union hKV hKV' H.left.2.1 H.right.2.1
  have hcount {X : ZFSet.{u}} (hX : X ∈ V)
      (hs : ∀ c ∈ X, ∃ j, (j = i ∨ j = h) ∧ ∃ d ∈ K₁, c = apply j d) : IsCountableIn V X := by
    refine isCountableIn_of_subset hX hUV (fun c hc ↦ ?_) hUc
    obtain ⟨j, hj, d, hd, rfl⟩ := hs c hc
    obtain ⟨K, J, -, -, rfl | rfl⟩ := hJ j hj
    exacts [ZFSet.mem_union.mpr (.inl (J.image hd)), ZFSet.mem_union.mpr (.inr (J.image hd))]
  -- a node of the union is the image of a node of the sequence
  have hrep {j d n} (hj : j = i ∨ j = h) (hd : d ∈ a n) : ∃ T x, d = ZFSet.pair T x ∧
      T ∈ trees V ∧ T ∈ K₁ ∧ x ∈ T ∧ x ∈ K₁ ∧ apply j d = ZFSet.pair (apply j T) x := by
    obtain ⟨K, J, hjP, -⟩ := hJ j hj
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp ((hgood n).1.2.1 hd)
    obtain ⟨hTK, hxK⟩ := hK.unpair (haK' n hd)
    exact ⟨T, x, rfl, hT, hTK, hx, hxK,
      (map_node J hP hjP (pair_mem_nodes.mpr ⟨hT, hx⟩) (haK' n hd)).2⟩
  have hqc : ZFSet.pair Q O ∈ P.P := by
    refine hfu.closed (pair_mem_conds.mpr
      ⟨⟨hQV, ZFSet.sep_subset, hcount hQV fun c hc ↦ ?_⟩,
      ⟨hOV, ZFSet.sep_subset, hcount hOV fun c hc ↦ ?_⟩, fun c hc d hd hcd ↦ ?_, fun c hc ↦ ?_,
      δ, hδ1, fun c hc ↦ ?_, fun Z hZ E' hE' ↦ ?_⟩) fun Z hZ ↦ ?_
    · obtain ⟨j, hj, n, d, hd, he⟩ := hQ.mp hc
      exact ⟨j, hj, d, haK' n hd, he⟩
    · obtain ⟨j, hj, n, d, hd, he⟩ := hO.mp hc
      exact ⟨j, hj, d, hFK' n hd, he⟩
    · obtain ⟨j, hj, n, d₁, hd₁, rfl⟩ := hQ.mp hc
      obtain ⟨j', hj', m, d₂, hd₂, rfl⟩ := hQ.mp hd
      obtain ⟨T, x, rfl, hT, hTK, -, -, he⟩ := hrep hj hd₁
      obtain ⟨S, y, rfl, hS, hSK, -, -, he'⟩ := hrep hj' hd₂
      rw [he, he'] at hcd ⊢
      obtain ⟨hTS, hxy⟩ := nodeLe_pair.mp hcd
      obtain rfl := tree_inj H hI hT hTK hS hSK hj hj' hTS
      have := (hgood (max n m)).2.2.1 _ (ham (le_max_left n m) hd₁) _
        (ham (le_max_right n m) hd₂) (nodeLe_pair.mpr ⟨rfl, hxy⟩)
      rw [hTS, (ZFSet.pair_inj.mp this).2]
    · obtain ⟨j, hj, n, d, hd, rfl⟩ := hQ.mp hc
      obtain ⟨K, J, -⟩ := hJ j hj
      obtain ⟨Z, hZ, hw⟩ := (hgood n).2.2.2.1 d hd
      have hZK := hFK' n hZ
      exact ⟨_, hO.mpr ⟨j, hj, n, Z, hZ, rfl⟩, (J.transfer_list (pureDelta0_watches 0 1) [Z, d]
        (by simp [hZK, haK' n hd]) hZK).mp hw⟩
    · obtain ⟨j, hj, n, d, hd, rfl⟩ := hQ.mp hc
      obtain ⟨T, x, rfl, hT, -, hx, hxK, he⟩ := hrep hj hd
      rw [he]
      exact levLe_pair.mpr (dom_subset_height hK (mem_trees.mp hT).2 hx hxK)
    · have hZp := (mem_proms.mp (ZFSet.sep_subset hZ)).2.1
      obtain ⟨j, hj, n₀, Y, hY, rfl⟩ := hO.mp hZ
      obtain ⟨K, J, -⟩ := hJ j hj
      have hN (n) (hn : n₀ ≤ n) (hvn : v n = Y) : ∃ s, ZFSet.pair δ s ∈ apply j Y ∧
          ∀ c ∈ s, (∃ d ∈ B (n + 1), Lift j d c) ∧ ∀ d ∈ B n, ¬ Lift j d c := by
        obtain ⟨h₁, h₂⟩ := (hstep n).2.2.2 (hvn ▸ hFm hn hY)
        rw [hvn] at h₁ h₂
        rcases hj with rfl | rfl
        exacts [((newLift_iff J).mp h₁).2, ((newLift_iff J).mp h₂).2]
      obtain ⟨n, s, hsZ, hsB, hsE⟩ := exists_avoid hBm (hv Y (hFK' n₀ hY)) hN (mem_fins.mp hE').2
      refine ⟨s, (ZFSet.pair_mem_prod.mp (hZp hsZ)).2, hsZ, hsE, fun c hc e he hec ↦ ?_⟩
      obtain ⟨d, hd, hdc⟩ := hsB c hc
      obtain ⟨T, x, rfl, hTK, rfl⟩ := (lift_iff J).mp hdc
      obtain ⟨_, _, he', hT, -⟩ := (hst (n + 1)).2.2.1 _ hd
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨j', hj', m, e, hem, rfl⟩ := hQ.mp he
      obtain ⟨S, y, rfl, hS, hSK, -, -, he'⟩ := hrep hj' hem
      rw [he'] at hec
      obtain ⟨hTS, hyx⟩ := nodeLe_pair.mp hec
      obtain rfl := tree_inj H hI hS hSK hT hTK hj' hj hTS
      exact (hst (max (n + 1) m)).2.2.2 _ (hBm (le_max_left _ _) hd) _
        (ham (le_max_right _ _) hem) (nodeLe_pair.mpr ⟨rfl, hyx⟩)
    · obtain ⟨j, hj, n, Y, hY, rfl⟩ := hO.mp hZ
      obtain ⟨K, J, hjP, -⟩ := hJ j hj
      exact ⟨_, _, hfu.map J hP hjP (hst n).1.1 (hst n).1.2,
        (J.mem_iff (hFK' n hY) (haK n).2).mp hY⟩
  refine ⟨fun n ↦ ZFSet.pair (a n) (F n), ?_, fun n ↦ ⟨(hst n).1.2,
    hfu.le_iff.mpr ⟨(hst _).1.1, (hst n).1.1, (hstep n).1⟩⟩, fun z hz ↦ ?_,
    ZFSet.pair Q O, fun n ↦ ⟨?_, ?_⟩⟩
  · exact (ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)).1
  · obtain ⟨n, -, rfl⟩ := hv z hz 0
    exact ⟨n + 1, (hstep n).2.2.1⟩
  · refine hfu.le_iff.mpr ⟨hqc, (hst n).1.1, condLe_pair.mpr ⟨fun d hd ↦ hQ.mpr
      ⟨i, .inl rfl, n, d, hd, (hI d (haK' n hd)).symm⟩, fun d hd ↦ hO.mpr
      ⟨i, .inl rfl, n, d, hd, (hI d (hFK' n hd)).symm⟩⟩⟩
  · simp only [H.map_pair (haK n).1 (haK n).2]
    refine hfu.le_iff.mpr ⟨hqc, hfu.map H hP hh (hst n).1.1 (hst n).1.2,
      condLe_pair.mpr ⟨fun d hd ↦ ?_, fun d hd ↦ ?_⟩⟩
    · obtain ⟨c, hc, rfl⟩ := (H.mem_image (haK n).1 (hgood n).1.2.2).mp hd
      exact hQ.mpr ⟨h, .inr rfl, n, c, hc, rfl⟩
    · obtain ⟨c, hc, rfl⟩ := (H.mem_image (haK n).2 (hgood n).2.1.2.2).mp hd
      exact hO.mpr ⟨h, .inr rfl, n, c, hc, rfl⟩

/-- **Total properness together with the isomorphism condition.** Below every condition `p` of
`K₁` there are a descending sequence in `K₁` meeting all dense sets of `K₁` and a condition `q`
below all members of the sequence and all their images. -/
theorem Fusable.exists_master (hfu : Fusable P) (H : IsoPair V θ K₁ K₂ h) (hP : nodes V ∈ K₁)
    (hh : apply h (nodes V) = nodes V) (hp : p ∈ P.P) (hpK : p ∈ K₁) :
    ∃ r : ℕ → ZFSet.{u}, r 0 = p ∧ (∀ n, r n ∈ K₁ ∧ P.Le (r (n + 1)) (r n)) ∧
      (∀ D ∈ K₁, D ⊆ P.P → P.IsDense D → ∃ n, r n ∈ D) ∧
      ∃ q, ∀ n, P.Le q (r n) ∧ P.Le q (apply h (r n)) := by
  let E := ZFSet.pairSep (fun z q ↦ (∀ b ∈ z, b ∈ P.P) →
    (∀ a ∈ P.P, ∃ b ∈ z, CondLe b a) → q ∈ z) K₁ P.P
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ b ∈ ρ 0, b ∈ ρ 2) →
      (∀ a ∈ ρ 2, ∃ b ∈ ρ 0, CondLe b a) → ρ 1 ∈ ρ 0) :=
    (PureDelta0.ball 0 (PureDelta0.mem 0 3)).imp ((PureDelta0.ball 2 (PureDelta0.bex 1
      (pureDelta0_condLe 0 1))).imp (PureDelta0.mem 1 0))
  have hE : E ∈ V := pairSep_mem ((hR.toDefinable2 (M := V) [P.P] (by simp [P.P_mem])).of_iff
    fun _ _ ↦ Iff.rfl) H.left.1 P.P_mem
  have hEm {z q} : ZFSet.pair z q ∈ E ↔ (z ∈ K₁ ∧ q ∈ P.P) ∧ ((∀ b ∈ z, b ∈ P.P) →
      (∀ a ∈ P.P, ∃ b ∈ z, CondLe b a) → q ∈ z) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨⟨hz, hq⟩, h⟩ ↦ ⟨z, hz, q, hq, rfl, h⟩⟩
    rintro ⟨_, hz, _, hq, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨hz, hq⟩, h⟩
  have hEh : Handles P K₁ E := fun z hz a F B hx ↦ by
    have hc {b G} (h : ZFSet.pair (ZFSet.pair b G) B ∈ stages P K₁ (Model.height V K₁)) :=
      ((mem_stages H.left.1).mp h).1.1
    by_cases hD : (∀ b ∈ z, b ∈ P.P) ∧ ∀ a ∈ P.P, ∃ b ∈ z, CondLe b a
    · obtain ⟨b, G, hs, hle, hd⟩ := hfu.exists_dense_step H.model₁ hP hx hz (fun b hb ↦ hD.1 b hb)
        fun a ha ↦ by
          obtain ⟨b, hb, hba⟩ := hD.2 a ha
          exact ⟨b, hb, hfu.le_iff.mpr ⟨hD.1 b hb, ha, hba⟩⟩
      exact ⟨b, G, hs, hle, hEm.mpr ⟨⟨hz, hc hs⟩, fun _ _ ↦ hd⟩⟩
    · exact ⟨a, F, hx, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩,
        hEm.mpr ⟨⟨hz, hc hx⟩, fun h₁ h₂ ↦ (hD ⟨h₁, h₂⟩).elim⟩⟩
  obtain ⟨r, h0, hr, hD, hq⟩ := hfu.exists_master_of_handles H hP hh hE hEh hp hpK
  refine ⟨r, h0, hr, fun D hDK hDs hd ↦ ?_, hq⟩
  obtain ⟨n, hn⟩ := hD D hDK
  refine ⟨n, (hEm.mp hn).2 (fun b hb ↦ hDs hb) fun a ha ↦ ?_⟩
  obtain ⟨b, hb, hba⟩ := hd a ha
  exact ⟨b, hb, (hfu.le_iff.mp hba).2.2⟩

/-- Fusion with tasks for the poset of all conditions. -/
theorem exists_master_of_handles (H : IsoPair V θ K₁ K₂ h) (hP : conds V ∈ K₁)
    (hh : apply h (conds V) = conds V) (hEV : E ∈ V) (hE : Handles (treePoset V) K₁ E)
    (hp : p ∈ conds V) (hpK : p ∈ K₁) :
    ∃ r : ℕ → ZFSet.{u}, r 0 = p ∧ (∀ n, r n ∈ K₁ ∧ (treePoset V).Le (r (n + 1)) (r n)) ∧
      (∀ z ∈ K₁, ∃ n, ZFSet.pair z (r n) ∈ E) ∧
      ∃ q, ∀ n, (treePoset V).Le q (r n) ∧ (treePoset V).Le q (apply h (r n)) :=
  fusable_treePoset.exists_master_of_handles H (model_nodes_mem H.model₁ hP) (map_nodes H hP hh)
    hEV hE hp hpK

/-- **Total properness.** Below every condition of a countable elementary submodel there is a
condition below a whole descending generic sequence of the submodel. -/
theorem exists_total_master (hK : Model V θ K) (hP : conds V ∈ K) (hp : p ∈ conds V)
    (hpK : p ∈ K) :
    ∃ r : ℕ → ZFSet.{u}, r 0 = p ∧ (∀ n, r n ∈ K ∧ (treePoset V).Le (r (n + 1)) (r n)) ∧
      (∀ D ∈ K, D ⊆ conds V → (treePoset V).IsDense D → ∃ n, r n ∈ D) ∧
      ∃ q, ∀ n, (treePoset V).Le q (r n) := by
  obtain ⟨i, I, hI⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  have hn := model_nodes_mem hK hP
  obtain ⟨r, h0, hr, hD, q, hq⟩ := fusable_treePoset.exists_master I hn (hI _ hn) hp hpK
  exact ⟨r, h0, hr, hD, q, fun n ↦ (hq n).1⟩

/-- **The isomorphism condition.** For an isomorphism of countable elementary submodels fixing
the poset, some generic condition below a given one forces the isomorphism to map the generic
filter into the generic filter. -/
theorem isPicIn_treePoset : IsPicIn V (treePoset V) := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨r, h0, hr, hD, q, hq⟩ := fusable_treePoset.exists_master H
    (model_nodes_mem H.model₁ hP) (map_nodes H hP hhP) hp hpK
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ (treePoset V).P) (hd : (treePoset V).IsDense D) :
      ∃ p ∈ Set.range r, p ∈ D ∧ p ∈ K₁ := by
    obtain ⟨n, hn⟩ := hD D hDK hs hd
    exact ⟨_, ⟨n, rfl⟩, hn, (hr n).1⟩
  refine ⟨q, h0 ▸ (hq 0).1, generic_of_filter (hq 0).1.mem_left hF ?_,
    moves_of_filter H hP hL hhL hF ?_ ?_⟩ <;> rintro _ ⟨n, rfl⟩
  exacts [(hq n).1, (hq n).1, (hq n).2]

/-- The poset is proper. -/
theorem isProperIn_treePoset : IsProperIn V (treePoset V) := isPicIn_treePoset.proper

end TopologyByExample.Forcing.TreePoset
