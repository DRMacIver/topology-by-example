/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Luzin
public import TopologyByExample.Forcing.ShortIteration.Guess
public import TopologyByExample.Forcing.Universe.Properties

/-!
# Disjoint closed nowhere dense sets from guesses

By recursion along the countable ordinals we turn a set of guesses into closed nowhere dense
sets `T δ` with disjoint bodies. A guess at `δ` says how much of a real is needed to
see that it is outside `T β`, for each `β < δ`, and `T δ` consists of those reals for which it is
right.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- From place `n` onwards the string `u` of length `b` has a single `1`, in the last place. -/
@[expose] def EndsWithOne (n b u : ZFSet.{u}) : Prop :=
  ∃ m ∈ b, b = insert m m ∧ m ∉ n ∧ ZFSet.pair m (zfNat 1) ∈ u ∧
    ∀ k ∈ m, k ∉ n → ZFSet.pair k ∅ ∈ u

/-- The initial segment of `x` of length `b`, if there is one, is outside `T` and does not end with
a single `1` after place `n`. -/
@[expose] def Passes (n b x T : ZFSet.{u}) : Prop :=
  ∀ v ∈ rndBinSeqs, v ⊆ x → dom v = b → v ∉ T ∧ ¬ EndsWithOne n b v

/-- The guess at `δ` covers all of `δ` and gives a large number at every stage. -/
@[expose] def GoodGuess (K δ : ZFSet.{u}) : Prop :=
  (∀ β ∈ δ, ∃ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, Guess K δ n β b) ∧
    ∀ n ∈ ZFSet.omega, ∃ β ∈ δ, ∃ b ∈ ZFSet.omega, n ∈ b ∧ Guess K δ n β b

/-- The function `τ` lists the trees obtained from the guesses `K` along `κ`. -/
@[expose] def IsTreeSequence (κ K τ : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ (ran τ) τ ∧ ∀ δ ∈ κ, ∀ t, t ∈ apply τ δ ↔ t ∈ rndBinSeqs ∧ GoodGuess K δ ∧
    ∀ n ∈ ZFSet.omega, ∀ β ∈ δ, ∀ b ∈ ZFSet.omega, Guess K δ n β b → Passes n b t (apply τ β)

section Definability

private theorem pure_guess (k d n β b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Guess (ρ k) (ρ d) (ρ n) (ρ β) (ρ b)) :=
  (PureDelta0.bex_pair_mem k ((PureDelta0.isPair (d + 2) (n + 2) 1).and
    (PureDelta0.isPair (β + 2) (b + 2) 0))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ, Guess]
      exact ⟨fun ⟨_, _, h, h1, h2⟩ ↦ h1 ▸ h2 ▸ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

private theorem pure_dom_eq (a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ a) = ρ b) :=
  ((PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))).and
    (PureDelta0.ball b (PureDelta0.mem_dom 0 (a + 1)))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun x ↦ ⟨h1 x, h2 x⟩,
        fun h ↦ ⟨fun _ hx ↦ h ▸ hx, fun _ hx ↦ h.symm ▸ hx⟩⟩

private theorem pure_ends (n b v e o : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ m ∈ ρ b, ρ b = insert m m ∧ m ∉ ρ n ∧
      ZFSet.pair m (ρ o) ∈ ρ v ∧ ∀ k ∈ m, k ∉ ρ n → ZFSet.pair k (ρ e) ∈ ρ v) :=
  PureDelta0.bex b ((PureDelta0.isSucc 0 (b + 1)).and ((PureDelta0.mem 0 (n + 1)).not.and
    ((PureDelta0.pair_mem 0 (o + 1) (v + 1)).and (PureDelta0.ball 0
      ((PureDelta0.mem 0 (n + 2)).not.imp (PureDelta0.pair_mem 0 (e + 2) (v + 2)))))))

private theorem pure_passes (n b x β τ r e o : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ v ∈ ρ r, v ⊆ ρ x → dom v = ρ b →
      (∀ Y ∈ ran (ρ τ), ZFSet.pair (ρ β) Y ∈ ρ τ → v ∉ Y) ∧
        ¬ ∃ m ∈ ρ b, ρ b = insert m m ∧ m ∉ ρ n ∧ ZFSet.pair m (ρ o) ∈ v ∧
          ∀ k ∈ m, k ∉ ρ n → ZFSet.pair k (ρ e) ∈ v) :=
  PureDelta0.ball r ((PureDelta0.subset 0 (x + 1)).imp ((pure_dom_eq 0 (b + 1)).imp
    ((PureDelta0.ball_ran (τ + 1) ((PureDelta0.pair_mem (β + 2) 0 (τ + 2)).imp
      (PureDelta0.mem 1 0).not)).and (pure_ends (n + 1) (b + 1) 0 (e + 1) (o + 1)).not)))

/-- The condition used in the recursion. The variables stand for `t`, `δ`, the sequence so far,
`ω`, the set of binary strings, `K`, `∅` and `1`. -/
private theorem pure_step : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ((∀ β ∈ ρ 1, ∃ n ∈ ρ 3, ∃ b ∈ ρ 3, Guess (ρ 5) (ρ 1) n β b) ∧
      ∀ n ∈ ρ 3, ∃ β ∈ ρ 1, ∃ b ∈ ρ 3, n ∈ b ∧ Guess (ρ 5) (ρ 1) n β b) ∧
    ∀ n ∈ ρ 3, ∀ β ∈ ρ 1, ∀ b ∈ ρ 3, Guess (ρ 5) (ρ 1) n β b →
      ∀ v ∈ ρ 4, v ⊆ ρ 0 → dom v = b → (∀ Y ∈ ran (ρ 2), ZFSet.pair β Y ∈ ρ 2 → v ∉ Y) ∧
        ¬ ∃ m ∈ b, b = insert m m ∧ m ∉ n ∧ ZFSet.pair m (ρ 7) ∈ v ∧
          ∀ k ∈ m, k ∉ n → ZFSet.pair k (ρ 6) ∈ v) :=
  ((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 5 (pure_guess 8 4 1 2 0)))).and
    (PureDelta0.ball 3 (PureDelta0.bex 2 (PureDelta0.bex 5
      ((PureDelta0.mem 2 0).and (pure_guess 8 4 2 1 0)))))).and
  (PureDelta0.ball 3 (PureDelta0.ball 2 (PureDelta0.ball 5 ((pure_guess 8 4 2 1 0).imp
    (pure_passes 2 0 3 1 5 7 9 10)))))

end Definability

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The model contains the sequence of trees obtained from a set of guesses in the model. -/
theorem exists_treeSequence {K κ : ZFSet.{u}} (hK : K ∈ M) (hκ : κ ∈ M)
    (ho : ZFSet.IsOrdinal κ) : ∃ τ ∈ M, IsTreeSequence κ K τ := by
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨hGM, hGD⟩ := sep_wfRec_mem_and_def (M := M) pure_step rndBinSeqs_mem
    [ZFSet.omega, rndBinSeqs, K, ∅, zfNat 1] (by
      simp [omega_mem, rndBinSeqs_mem, hK, h1, empty_mem M])
  set G := fun n r : ZFSet.{u} ↦ ZFSet.sep (fun p ↦ _) rndBinSeqs with hG
  let τ := wfRecGraph G κ
  have hmem {δ : ZFSet.{u}} (hδ : δ ∈ κ) : ZFSet.pair δ (wfRec G δ) ∈ τ :=
    mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩
  have hf : ZFSet.IsFunc κ (ran τ) τ := by
    refine ⟨fun p hp ↦ ?_, fun δ hδ ↦ ⟨_, hmem hδ, fun y hy ↦ ?_⟩⟩
    · obtain ⟨δ, hδ, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hδ, mem_ran.mpr ⟨δ, hp⟩⟩
    · obtain ⟨δ', -, he⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  have ha {δ : ZFSet.{u}} (hδ : δ ∈ κ) : apply τ δ = wfRec G δ :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (hmem hδ)
  refine ⟨τ, wfRecGraph_mem hGM hGD hκ, hf, fun δ hδ t ↦ ?_⟩
  rw [ha hδ, wfRec_eq]
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ and_congr Iff.rfl ?_)
  refine forall₂_congr fun n _ ↦ forall₂_congr fun β hβ ↦ forall₂_congr fun b _ ↦
    imp_congr_right fun _ ↦ forall₂_congr fun v _ ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
  have hβκ := ho.isTransitive.mem_trans hβ hδ
  have hb : ZFSet.pair β (apply τ β) ∈ wfRecGraph G δ :=
    mem_wfRecGraph.mpr ⟨β, hβ, by rw [ha hβκ]⟩
  refine ⟨fun h ↦ h _ (mem_ran.mpr ⟨β, hb⟩) hb, fun h Y _ hY ↦ ?_⟩
  obtain ⟨β', -, he⟩ := mem_wfRecGraph.mp hY
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rwa [← ha hβκ]

variable {κ K τ δ β x : ZFSet.{u}}

private theorem passes_iff {n b T : ZFSet.{u}} :
    Passes n b x T ↔ ∀ v ∈ rndBinSeqs, v ⊆ x → Passes n b v T :=
  ⟨fun h _ _ hv w hw hwv ↦ h w hw (hwv.trans hv), fun h v hv hvx ↦ h v hv hvx v hv fun _ h ↦ h⟩

/-- Membership in the closed set coded by one of the trees. -/
theorem IsTreeSequence.body_iff (h : IsTreeSequence κ K τ) (hδ : δ ∈ κ) :
    InTreeBody x (apply τ δ) ↔ GoodGuess K δ ∧
      ∀ n ∈ ZFSet.omega, ∀ β ∈ δ, ∀ b ∈ ZFSet.omega, Guess K δ n β b →
        Passes n b x (apply τ β) := by
  refine ⟨fun hb ↦ ?_, fun ⟨hg, hp⟩ v hv hvx ↦ (h.2 δ hδ v).mpr ⟨hv, hg, fun n hn β hβ b hb hG ↦
    passes_iff.mp (hp n hn β hβ b hb hG) v hv hvx⟩⟩
  have h' v hv hvx := (h.2 δ hδ v).mp (hb v hv hvx)
  exact ⟨(h' ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset _)).2.1, fun n hn β hβ b hb hG ↦
    passes_iff.mpr fun v hv hvx ↦ (h' v hv hvx).2.2 n hn β hβ b hb hG⟩

/-- A real is in at most one of the closed sets. -/
theorem IsTreeSequence.disjoint (h : IsTreeSequence κ K τ) (hδ : δ ∈ κ) (hβ : β ∈ δ)
    (hx : x ∈ cantorRealsIn M) (h1 : InTreeBody x (apply τ δ)) : ¬ InTreeBody x (apply τ β) := by
  intro h2
  obtain ⟨hg, hp⟩ := (h.body_iff hδ).mp h1
  obtain ⟨n, hn, b, hb, hG⟩ := hg.1 β hβ
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hb
  have hxf := (mem_cantorRealsIn.mp hx).2
  have hv := restrict_mem_rndBinSeqs_of_cantor hxf k
  have hs : restrict x (zfNat k) ⊆ x := fun _ h ↦ (mem_restrict.mp h).1
  have hd : dom (restrict x (zfNat k)) = zfNat k := dom_eq_of_isFunc (prefix_mem_finSeqs hxf k).1
  exact (hp n hn β hβ _ hb hG _ hv hs hd).1 (h2 _ hv hs)

private theorem exists_zeros {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) {n : ℕ}
    (hd : dom s = zfNat n) (j : ℕ) : ∃ t ∈ rndBinSeqs, dom t = zfNat (n + j) ∧ s ⊆ t ∧
      ∀ k ∈ zfNat.{u} (n + j), k ∉ zfNat.{u} n → ZFSet.pair k ∅ ∈ t := by
  induction j with
  | zero => exact ⟨s, hs, hd, fun _ h ↦ h, fun k h h' ↦ (h' h).elim⟩
  | succ j ih =>
    obtain ⟨t, ht, htd, hst, hz⟩ := ih
    refine ⟨snoc t ∅, snoc_mem_rndBinSeqs ht empty_mem_zfNat_two, ?_,
      fun p hp ↦ mem_snoc.mpr (.inr (hst hp)), fun k hk hkn ↦ ?_⟩
    · rw [dom_snoc (rndBinSeqs_subset_finSeqs ht) ZFSet.omega_zero, htd]
      rfl
    · rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
      · exact mem_snoc.mpr (.inl (by rw [htd]; rfl))
      · exact mem_snoc.mpr (.inr (hz k hk hkn))

/-- The closed sets are nowhere dense. -/
theorem IsTreeSequence.nowhereDense (h : IsTreeSequence κ K τ) (hδ : δ ∈ κ) :
    IsNowhereDenseTree (apply τ δ) := by
  refine ⟨fun t ht ↦ ((h.2 δ hδ t).mp ht).1, fun s hs ↦ ?_⟩
  by_cases hsT : s ∈ apply τ δ
  swap
  · exact ⟨s, hs, fun _ h ↦ h, hsT⟩
  obtain ⟨-, hg, -⟩ := (h.2 δ hδ s).mp hsT
  obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨β, hβ, b, hb, hnb, hG⟩ := hg.2 _ hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hb
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_lt (zfNat_mem_iff.mp hnb)
  obtain ⟨t, ht, htd, hst, hz⟩ := exists_zeros hs (dom_eq_of_isFunc hsf) j
  have ht' := snoc_mem_rndBinSeqs ht one_mem_zfNat_two
  refine ⟨_, ht', fun p hp ↦ mem_snoc.mpr (.inr (hst hp)), fun hT ↦ ?_⟩
  refine (((h.2 δ hδ _).mp hT).2.2 _ hm β hβ _ hb hG _ ht' (fun _ h ↦ h) ?_).2
    ⟨zfNat (n + j), zfNat_mem_iff.mpr (Nat.lt_succ_self _), rfl, fun h ↦ ?_,
      mem_snoc.mpr (.inl (by rw [htd])), fun k hk hkn ↦ mem_snoc.mpr (.inr (hz k hk hkn))⟩
  · rw [dom_snoc (rndBinSeqs_subset_finSeqs ht) (zfNat_mem_omega 1), htd]
    rfl
  · have := zfNat_mem_iff.mp h
    omega

/-- If the closed sets cover all reals of a model in which some set of `ℵ₁` reals is nonmeagre, they
give a partition of Cantor space into `ℵ₁` closed sets. -/
theorem IsTreeSequence.closedPartitionIn (h : IsTreeSequence (aleph1In M) K τ) (hτ : τ ∈ M)
    (hU : MeagreUniformityEqAleph1In M)
    (hc : ∀ x ∈ cantorRealsIn M, ∃ δ ∈ aleph1In M, InTreeBody x (apply τ δ)) :
    ClosedPartitionIn M := by
  have ht := TransitiveModel.trans (M := M)
  have h1 := aleph1In_mem (M := M)
  have hr := ran_mem hτ
  have hT := isFunction_of_isFunc h.1
  let 𝒦 := ZFSet.sep (fun T ↦ ∃ x ∈ cantorRealsIn M, InTreeBody x T) (ran τ)
  have h𝒦 : 𝒦 ∈ M := sep_mem_of_definable ((DefinablePred.bex_const ht cantorRealsIn_mem
    (DefinablePred.ball_const ht rndBinSeqs_mem
      ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)).toDefinablePred)).of_iff
        fun _ _ ↦ Iff.rfl) hr
  have hran {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M) : apply τ δ ∈ ran τ :=
    mem_ran.mpr ⟨δ, pair_apply_mem hT ((dom_eq_of_isFunc h.1).symm ▸ hδ)⟩
  have hex {T : ZFSet.{u}} (h' : T ∈ 𝒦) : ∃ δ ∈ aleph1In M, T = apply τ δ := by
    obtain ⟨δ, hδ⟩ := mem_ran.mp (ZFSet.mem_sep.mp h').1
    exact ⟨δ, (ZFSet.pair_mem_prod.mp (h.1.1 hδ)).1, (apply_eq_of_mem hT hδ).symm⟩
  refine ⟨𝒦, h𝒦, hasInjectionIn_trans h𝒦 hr h1 (hasInjectionIn_of_subset h𝒦 ZFSet.sep_subset)
    (hasInjectionIn_ran_of_func h1 hτ h.1), fun hcount ↦ ?_, fun T hT ↦ (ZFSet.mem_sep.mp hT).2,
    fun x hx ↦ ?_⟩
  · obtain ⟨X, -, -, hX, hXs⟩ := hU
    obtain ⟨x, hx, hno⟩ := hXs 𝒦 h𝒦 hcount fun T hT ↦ by
      obtain ⟨δ, hδ, rfl⟩ := hex hT
      exact h.nowhereDense hδ
    obtain ⟨δ, hδ, hb⟩ := hc x (hX hx)
    exact hno _ (ZFSet.mem_sep.mpr ⟨hran hδ, x, hX hx, hb⟩) hb
  · obtain ⟨δ, hδ, hb⟩ := hc x hx
    refine ⟨_, ⟨ZFSet.mem_sep.mpr ⟨hran hδ, x, hx, hb⟩, hb⟩, fun T ⟨hT, hxT⟩ ↦ ?_⟩
    obtain ⟨γ, hγ, rfl⟩ := hex hT
    have ho := isOrdinal_aleph1In (M := M)
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hδ) with hlt | rfl | hlt
    · exact (h.disjoint hδ hlt hx hb hxT).elim
    · rfl
    · exact (h.disjoint hγ hlt hx hxT hb).elim

/-- The function `g` says how much of `x` is needed to see that `x` is outside the closed sets. -/
@[expose] def IsPassBound (κ τ x g : ZFSet.{u}) : Prop :=
  ∀ β ∈ κ, ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair n β) k ∈ g →
    n ∈ k ∧ ∀ b ∈ ZFSet.omega, k ⊆ b → Passes n b x (apply τ β)

private theorem raw_iff (h : IsTreeSequence κ K τ) (hβ : β ∈ κ) {v : ZFSet.{u}} :
    (∀ Y ∈ ran τ, ZFSet.pair β Y ∈ τ → v ∉ Y) ↔ v ∉ apply τ β := by
  have hf := isFunction_of_isFunc h.1
  have hp := pair_apply_mem hf ((dom_eq_of_isFunc h.1).symm ▸ hβ)
  exact ⟨fun h ↦ h _ (mem_ran.mpr ⟨β, hp⟩) hp, fun h Y _ hY ↦ apply_eq_of_mem hf hY ▸ h⟩

private theorem raw_passes_iff (h : IsTreeSequence κ K τ) (hβ : β ∈ κ) {n b : ZFSet.{u}} :
    (∀ v ∈ rndBinSeqs, v ⊆ x → dom v = b → (∀ Y ∈ ran τ, ZFSet.pair β Y ∈ τ → v ∉ Y) ∧
        ¬ ∃ m ∈ b, b = insert m m ∧ m ∉ n ∧ ZFSet.pair m (zfNat 1) ∈ v ∧
          ∀ k ∈ m, k ∉ n → ZFSet.pair k ∅ ∈ v) ↔ Passes n b x (apply τ β) :=
  forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
    and_congr (raw_iff h hβ) Iff.rfl

/-- The constants in the formula of `IsTreeSequence.exists_pureDelta0`. -/
@[expose] def treeConstants (κ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => ZFSet.omega
  | 1 => zfNat 2
  | 2 => κ
  | 3 => rndBinSeqs
  | 4 => τ
  | 5 => ∅
  | _ => zfNat 1

/-- The constants belong to every transitive model containing the sequence of trees. -/
theorem treeConstants_mem (hκ : κ ∈ M) (hτ : τ ∈ M) (i : ℕ) : treeConstants κ τ i ∈ M := by
  have h (n : ℕ) : zfNat.{u} n ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  rcases i with _ | _ | _ | _ | _ | _ | i
  exacts [omega_mem, h 2, hκ, rndBinSeqs_mem, hτ, empty_mem M, h 1]

/-- A bounded formula says that a real is in none of the closed sets, with a bound as witness. -/
theorem IsTreeSequence.exists_pureDelta0 (h : IsTreeSequence κ K τ) :
    ∃ P : (ℕ → ZFSet.{u}) → Prop, PureDelta0 P ∧ ∀ x g : ZFSet.{u},
      P (envCons x (envCons g (treeConstants κ τ))) ↔ ZFSet.IsFunc ZFSet.omega (zfNat 2) x ∧
        (∀ β ∈ κ, ¬ InTreeBody x (apply τ β)) ∧ IsPassBound κ τ x g := by
  refine ⟨_, (PureDelta0.isFunc 2 3 0).and ((PureDelta0.ball 4 (PureDelta0.bex 6
    ((PureDelta0.subset 0 2).and (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 2 0 9).imp
      (PureDelta0.mem 1 0).not))))).and (PureDelta0.ball 4 (PureDelta0.ball 3 (PureDelta0.ball 4
        ((PureDelta0.bex_dom 4 ((PureDelta0.isPair 2 3 0).and (PureDelta0.pair_mem 0 1 5))).imp
          ((PureDelta0.mem 1 0).and (PureDelta0.ball 5 ((PureDelta0.subset 1 0).imp
            (pure_passes 2 0 4 3 10 9 11 12))))))))), fun x g ↦ ?_⟩
  refine and_congr Iff.rfl (and_congr (forall₂_congr fun β hβ ↦ ?_) (forall₂_congr fun β hβ ↦
    forall₂_congr fun n _ ↦ forall₂_congr fun k _ ↦ imp_congr ?_ (and_congr Iff.rfl
      (forall₂_congr fun b _ ↦ imp_congr_right fun _ ↦ raw_passes_iff h hβ))))
  · refine Iff.trans (exists_congr fun v ↦ and_congr Iff.rfl (and_congr Iff.rfl (raw_iff h hβ))) ?_
    simp [InTreeBody, treeConstants]
  · exact ⟨fun ⟨_, _, he, hz⟩ ↦ he ▸ hz, fun hz ↦ ⟨_, mem_dom.mpr ⟨_, hz⟩, rfl, hz⟩⟩

private theorem exists_passes_large (h : IsTreeSequence κ K τ) (hβ : β ∈ κ)
    (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (hb : ¬ InTreeBody x (apply τ β)) (n : ℕ) :
    ∃ k : ℕ, n < k ∧ ∀ b : ℕ, k ≤ b → Passes (zfNat n) (zfNat b) x (apply τ β) := by
  obtain ⟨v, hv, hvx, hvT⟩ : ∃ v ∈ rndBinSeqs, v ⊆ x ∧ v ∉ apply τ β := by
    simpa [InTreeBody] using hb
  obtain ⟨m, hm, hvf⟩ := mem_finSeqs.mp hv
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hvd := dom_eq_of_isFunc hvf
  have hout {b : ℕ} (hmb : m ≤ b) {w : ZFSet.{u}} (hwx : w ⊆ x)
      (hwd : dom w = zfNat b) : w ∉ apply τ β := by
    intro hwT
    have hvw : v ⊆ w := fun p hp ↦ by
      obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (hvf.1 hp)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hm hi)
      have hib : zfNat i ∈ dom w := hwd ▸ zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hi).trans_le hmb)
      obtain ⟨z, hz⟩ := mem_dom.mp hib
      have he := (apply_eq_of_mem (isFunction_of_isFunc hx) (hwx hz)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hx) (hvx hp))
      exact he ▸ hz
    obtain ⟨-, hg, hp⟩ := (h.2 β hβ w).mp hwT
    exact hvT ((h.2 β hβ v).mpr ⟨hv, hg, fun n hn γ hγ b hb hG ↦
      passes_iff.mp (hp n hn γ hγ b hb hG) v hv hvw⟩)
  by_cases he : ∃ b : ℕ, ∃ w, w ⊆ x ∧ EndsWithOne (zfNat n) (zfNat b) w
  · obtain ⟨c, w, hwx, hw⟩ := he
    refine ⟨max m (max (c + 1) (n + 1)), by omega, fun b hb v' _ hvx' hvd' ↦
      ⟨hout (by omega) hvx' hvd', fun ⟨j, hj, hje, _, _, hz⟩ ↦ ?_⟩⟩
    obtain ⟨i, hi, -, hin, h1, -⟩ := hw
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega c) hi)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega b) hj)
    have hij : i < j := by
      have h1 := zfNat_mem_iff.mp hi
      have h2 : zfNat.{u} b = zfNat (j + 1) := hje
      have h3 := zfNat_subset_iff.mp h2.subset
      omega
    have h0 := hvx' (hz _ (zfNat_mem_iff.mpr hij) hin)
    have he := (apply_eq_of_mem (isFunction_of_isFunc hx) h0).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hx) (hwx h1))
    have h01 : zfNat.{u} 0 ∈ zfNat.{u} 1 := zfNat_mem_iff.mpr Nat.zero_lt_one
    exact ZFSet.notMem_empty _ (he ▸ h01)
  · push Not at he
    exact ⟨max m (n + 1), by omega, fun b hb w _ hwx hwd ↦
      ⟨hout (by omega) hwx hwd, he b w hwx⟩⟩

/-- A real in none of the closed sets has a bound. -/
theorem IsTreeSequence.exists_passBound (h : IsTreeSequence κ K τ) (hκ : κ ∈ M) (hτ : τ ∈ M)
    (hx : x ∈ cantorRealsIn M) (hb : ∀ β ∈ κ, ¬ InTreeBody x (apply τ β)) :
    ∃ g ∈ M, ZFSet.IsFunc (ZFSet.prod ZFSet.omega κ) ZFSet.omega g ∧ IsPassBound κ τ x g := by
  obtain ⟨hxM, hxf⟩ := mem_cantorRealsIn.mp hx
  let P (p k : ZFSet.{u}) := ∃ β ∈ κ, ∃ n ∈ ZFSet.omega, p = ZFSet.pair n β ∧ n ∈ k ∧
    ∀ b ∈ ZFSet.omega, k ⊆ b → ∀ v ∈ rndBinSeqs, v ⊆ x → dom v = b →
      (∀ Y ∈ ran τ, ZFSet.pair β Y ∈ τ → v ∉ Y) ∧
        ¬ ∃ m ∈ b, b = insert m m ∧ m ∉ n ∧ ZFSet.pair m (zfNat 1) ∈ v ∧
          ∀ k ∈ m, k ∉ n → ZFSet.pair k ∅ ∈ v
  have hc := treeConstants_mem hκ hτ
  have hP : Definable2 M P := by
    have h := (PureDelta0.bex 2 (PureDelta0.bex 2 ((PureDelta0.isPair 0 1 9).and
      ((PureDelta0.mem 0 10).and (PureDelta0.ball 3 ((PureDelta0.subset 11 0).imp
        (pure_passes 1 0 3 2 7 6 8 9))))))).toDefinablePred (M := M)
    exact ((((((h.spec hxM).spec (hc 0)).spec (hc 2)).spec (hc 3)).spec (hc 4)).spec (hc 5)).spec
      (hc 6) |>.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (prod_mem omega_mem hκ) omega_mem hP
    fun p hp ↦ by
      obtain ⟨n, hn, β, hβ, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨k, hnk, hk⟩ := exists_passes_large h hβ hxf (hb β hβ) n
      refine ⟨_, zfNat_mem_omega k, β, hβ, _, hn, rfl, zfNat_mem_iff.mpr hnk, fun b hb hkb ↦ ?_⟩
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      refine (raw_passes_iff h hβ).mpr (hk b (not_lt.mp fun hlt ↦ ?_))
      exact ZFSet.mem_irrefl _ (hkb (zfNat_mem_iff.mpr hlt))
  refine ⟨g, hg, hgf, fun β hβ n hn k _ hk ↦ ?_⟩
  obtain ⟨β', -, n', -, he, hnk, hp⟩ := hgs _ (ZFSet.pair_mem_prod.mpr ⟨hn, hβ⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hk] at hnk hp
  exact ⟨hnk, fun b hb hkb ↦ (raw_passes_iff h hβ).mp (hp b hb hkb)⟩

end TopologyByExample.Forcing
