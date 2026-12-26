/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.StagedThin

/-!
# Stationary families of branches

Consider branches `x u` for `u` in a stationary set `A`, and the places below `u` where branches
given by earlier members of `A` leave `x u`. If these places are unbounded for each stationary
subset of `A`, then in a staged system almost all `u` have no exceptional node of length at least
`u` above the restriction of `x u` to `u`. The proof is that for uncountable families, with
nonstationary sets in place of countable sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System} {A B T : Set OmegaOne} {x y : OmegaOne → Branch}
  {D : OmegaOne → OmegaOne} {u : OmegaOne}

/-! ### Stationary sets -/

theorem IsStat.mono (h : IsStat A) (hAB : A ⊆ B) : IsStat B := fun f ↦
  let ⟨δ, hδ, h⟩ := h f
  ⟨δ, hAB hδ, h⟩

private theorem exists_dominating (f : OmegaOne → OmegaOne → OmegaOne) :
    ∃ g : OmegaOne → OmegaOne, ∀ w ζ ξ, w ≤ ξ → ζ ≤ ξ → f w ζ < g ξ := by
  have h (ξ : OmegaOne) : ∃ β, ∀ c ∈ image2 f (insert ξ (Iio ξ)) (insert ξ (Iio ξ)), c < β :=
    exists_forall_lt (((countable_Iio ξ).insert ξ).image2 ((countable_Iio ξ).insert ξ) f)
  choose g hg using h
  exact ⟨g, fun w ζ ξ hw hζ ↦ hg ξ _ ⟨w, hw.eq_or_lt, ζ, hζ.eq_or_lt, rfl⟩⟩

/-- The set of all countable ordinals is stationary. -/
theorem isStat_univ : IsStat univ := fun f ↦ by
  obtain ⟨g, hg⟩ := exists_dominating fun _ ↦ f
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  let c (n : ℕ) : OmegaOne := g^[n] o
  have hc (n) (ξ) (hξ : ξ ≤ c n) : f ξ < c (n + 1) := by
    change f ξ < g^[n + 1] o
    rw [Function.iterate_succ_apply']
    exact hg _ ξ _ le_rfl hξ
  have hw := wellFounded_lt (α := OmegaOne)
  have hne : {b | ∀ n, c n < b}.Nonempty :=
    let ⟨b, hb⟩ := exists_forall_lt (countable_range c)
    ⟨b, fun n ↦ hb _ ⟨n, rfl⟩⟩
  have hu := hw.min_mem _ hne
  refine ⟨hw.min _ hne, mem_univ _, ⟨_, hu 0⟩, fun ξ hξ ↦ ?_⟩
  have h : ¬ ∀ n, c n < ξ := fun h ↦ hw.not_lt_min _ h hξ
  push Not at h
  obtain ⟨n, hn⟩ := h
  exact (hc n ξ hn).trans (hu (n + 1))

/-- A diagonal union of nonstationary sets is not stationary. -/
theorem IsStat.exists_of_diagonal {N : OmegaOne → Set OmegaOne}
    (h : IsStat {u | ∃ w < u, u ∈ N w}) : ∃ w, IsStat (N w) := by
  by_contra! hN
  simp only [IsStat, not_forall] at hN
  choose f hf using hN
  obtain ⟨g, hg⟩ := exists_dominating f
  obtain ⟨u, ⟨w, hwu, hu⟩, hne, hcl⟩ := h g
  refine hf w ⟨u, hu, hne, fun ζ hζ ↦ ?_⟩
  exact (hg w ζ _ (le_max_left _ _) (le_max_right _ _)).trans (hcl _ (max_lt hwu hζ))

/-- A stationary set divided into countably many parts has a stationary part. -/
theorem IsStat.exists_fiber {β : Type*} [Countable β] (h : IsStat A) (φ : OmegaOne → β) :
    ∃ q, IsStat {u ∈ A | φ u = q} := by
  by_contra! hN
  simp only [IsStat, not_forall] at hN
  choose f hf using hN
  choose g hg using fun ξ ↦ exists_forall_lt (countable_range fun q ↦ f q ξ)
  obtain ⟨u, hu, hne, hcl⟩ := h g
  exact hf (φ u) ⟨u, ⟨hu, rfl⟩, hne, fun ξ hξ ↦ (hg ξ _ ⟨_, rfl⟩).trans (hcl ξ hξ)⟩

theorem IsStat.diff (h : IsStat A) (hB : ¬ IsStat B) : IsStat (A \ B) := by
  classical
  obtain ⟨q, hq⟩ := h.exists_fiber fun u ↦ decide (u ∈ B)
  cases q
  · exact hq.mono fun u hu ↦ ⟨hu.1, of_decide_eq_false hu.2⟩
  · exact (hB (hq.mono fun u hu ↦ of_decide_eq_true hu.2)).elim

theorem IsStat.exists_mem (h : IsStat A) : ∃ u, u ∈ A :=
  let ⟨u, hu, _⟩ := h id
  ⟨u, hu⟩

/-- A stationary set has large members. -/
theorem IsStat.exists_gt (h : IsStat A) (b : OmegaOne) : ∃ u ∈ A, b < u :=
  let ⟨u, hu, ⟨ξ, hξ⟩, hcl⟩ := h fun _ ↦ b
  ⟨u, hu, hcl ξ hξ⟩

/-! ### The places where earlier branches leave -/

theorem lt_of_mem_drops {d : OmegaOne} (h : d ∈ drops A x D u) : d < u := h.1

theorem drops_mono (h : A ⊆ B) : drops A x D u ⊆ drops B x D u := fun _ ⟨hd, w, hw, h'⟩ ↦
  ⟨hd, w, h hw, h'⟩

private theorem drops_congr_subset (h : ∀ u ∈ A, AgreeBelow (x u) (y u) u) (hu : u ∈ A) :
    drops A x D u ⊆ drops A y D u := by
  rintro d ⟨hd, w, hw, hwu, h'⟩
  refine ⟨hd, w, hw, hwu, h'.imp (fun ⟨hdw, h'⟩ ↦ ⟨hdw, ?_⟩) fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, ?_⟩⟩
  · exact ((h'.congr hd (h u hu)).symm.congr hdw (h w hw)).symm
  · exact ((h u hu).mono hwu.le).symm.trans (h₃.trans (h w hw))

theorem drops_congr (h : ∀ u ∈ A, AgreeBelow (x u) (y u) u) (hu : u ∈ A) :
    drops A x D u = drops A y D u :=
  (drops_congr_subset h hu).antisymm (drops_congr_subset (fun u hu ↦ (h u hu).symm) hu)

theorem Recurrent.mono (h : Recurrent A x D) (hB : B ⊆ A) : Recurrent B x D := fun T hT ↦
  h T (hT.trans hB)

theorem Recurrent.congr (h : Recurrent A x D) (hxy : ∀ u ∈ A, AgreeBelow (x u) (y u) u) :
    Recurrent A y D := fun T hT hTs ξ ↦
  let ⟨u, hu, d, hd, hξ⟩ := h T hT hTs ξ
  ⟨u, hu, d, drops_congr (fun u hu ↦ hxy u (hT hu)) hu ▸ hd, hξ⟩

/-- The places are unbounded below almost all members. -/
theorem Recurrent.not_isStat (h : Recurrent A x D) :
    ¬ IsStat {u ∈ A | ¬ ∀ ξ < u, ∃ d ∈ drops A x D u, ξ < d} := by
  intro hs
  obtain ⟨ξ, hξ⟩ := IsStat.exists_of_diagonal
    (N := fun ξ ↦ {u ∈ A | ∀ d ∈ drops A x D u, d ≤ ξ}) (hs.mono fun u hu ↦ by
      have := hu.2
      push Not at this
      obtain ⟨ξ, hξ, h⟩ := this
      exact ⟨ξ, hξ, hu.1, h⟩)
  obtain ⟨c, hc⟩ := exists_gt' ξ
  obtain ⟨u, hu, d, hd, hcd⟩ := h _ (sep_subset _ _) hξ c
  exact ((hc.trans_le hcd).trans_le (hu.2 d (drops_mono (sep_subset _ _) hd))).false

/-- The branch which leaves `x` at `d`. -/
@[expose] noncomputable def flip (x : Branch) (d : OmegaOne) : Branch := Function.update x d (!x d)

theorem isDiff_flip (x : Branch) (d : OmegaOne) : IsDiff x (flip x d) d := by
  refine ⟨fun b hb ↦ (Function.update_of_ne hb.ne _ _).symm, ?_⟩
  have h : flip x d d = !x d := Function.update_self _ _ _
  rw [h]
  exact Bool.not_ne_self (x d) |>.symm

theorem levels_flip {H : Set OmegaOne} {z : Branch} {a : OmegaOne} (hH : ∀ d ∈ H, d < u) :
    S.levels (flip z '' H) u z a = S.level z a '' H := by
  ext n
  constructor
  · rintro ⟨_, ⟨d, hd, rfl⟩, d', -, h, rfl⟩
    exact ⟨d, hd, by rw [h.unique (isDiff_flip z d)]⟩
  · rintro ⟨d, hd, rfl⟩
    exact ⟨_, ⟨d, hd, rfl⟩, d, hH d hd, isDiff_flip z d, rfl⟩

/-- If there are no exceptional nodes from `u` to `c`, then `z` is a limit at `c` of the branches
which leave it in `H`. -/
theorem isLimitAt_flip {H : Set OmegaOne} {z : Branch} {c : OmegaOne} (hH : ∀ d ∈ H, d < u)
    (hu : ∀ ξ < u, ∃ d ∈ H, ξ < d) (hne : (Iio u).Nonempty)
    (hg : ∀ b, u ≤ b → b < c → GoodOn S H z b) (hc : u ≤ c) :
    S.IsLimitAt (flip z '' H) z c := by
  have hdiff : ∀ w ∈ flip z '' H, ¬ AgreeBelow z w u := by
    rintro _ ⟨d, hd, rfl⟩
    exact not_agreeBelow_iff.mpr ⟨d, hH d hd, isDiff_flip z d⟩
  refine isLimitAt_of_good (a := u) (fun t ht ↦ ?_) hdiff le_rfl (fun b h₁ h₂ ↦ ?_) hc
  · obtain ⟨ξ₀, hξ₀⟩ := hne
    obtain ⟨d, hd, hlt⟩ := hu ((insert ξ₀ t).max' (Finset.insert_nonempty _ _))
      ((Finset.max'_lt_iff _ _).mpr fun b hb ↦ (Finset.mem_insert.mp hb).elim
        (fun h ↦ h ▸ hξ₀) (ht b))
    exact ⟨_, ⟨d, hd, rfl⟩, hdiff _ ⟨d, hd, rfl⟩, fun b hb ↦ mem_nb_of_agree (isDiff_flip z d).1
      ((Finset.le_max' _ b (Finset.mem_insert_of_mem hb)).trans_lt hlt)⟩
  · have := hg b h₁ h₂
    unfold GoodOn at this
    rwa [GoodAt, levels_flip hH]

/-- If there are no exceptional nodes from `u` to `c`, then the levels at `c` are unbounded. -/
private theorem infinite_image {H : Set OmegaOne} {z : Branch} {c : OmegaOne}
    (hH : ∀ d ∈ H, d < u) (hu : ∀ ξ < u, ∃ d ∈ H, ξ < d) (hne : (Iio u).Nonempty)
    (hg : ∀ b, u ≤ b → b < c → GoodOn S H z b) (hc : u ≤ c) : (S.level z c '' H).Infinite := by
  rw [← levels_flip hH]
  refine (isLimitAt_flip hH hu hne hg hc).infinite_levels ?_ hc
  rintro _ ⟨d, hd, rfl⟩
  exact not_agreeBelow_iff.mpr ⟨d, hH d hd, isDiff_flip z d⟩

/-! ### The main lemma -/

variable {L : Type*} [LinearOrder L] {stage : OmegaOne → Branch → L}

/-- The indices of the members with an exceptional node above them at which `P` holds. -/
private def bad (S : System) (A : Set OmegaOne) (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne)
    (P : OmegaOne → Branch → Prop) : Set OmegaOne :=
  {u | u ∈ A ∧ ∃ y b, u ≤ b ∧ AgreeBelow (x u) y u ∧ P b y ∧ ¬ GoodOn S (drops A x D u) y b}

/-- Almost no members of a family have exceptional nodes of stage less than `e`. -/
private def Fine (S : System) (stage : OmegaOne → Branch → L) (e : L) : Prop :=
  ∀ (A : Set OmegaOne) (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne), Recurrent A x D →
    ¬ IsStat (bad S A x D fun b y ↦ stage b y < e)

private theorem not_isStat_bad_of_fine (hS : IsStaged S stage) {P : OmegaOne → Branch → Prop}
    (hP : ∀ b y, P b y → Fine S stage (stage b y)) (hA : Recurrent A x D) :
    ¬ IsStat (bad S A x D P) := by
  intro hU
  have : Nonempty Branch := ⟨fun _ ↦ false⟩
  have : Nonempty OmegaOne := ⟨hU.exists_mem.choose⟩
  have hw (u) (hu : u ∈ bad S A x D P) : ∃ y b, u ≤ b ∧ AgreeBelow (x u) y u ∧ P b y ∧
      ¬ GoodOn S (drops A x D u) y b ∧ ∃ (v : Bool) (m : ℕ), ∀ n ∈ S.level y b '' drops A x D u,
        S.real b y n = v → n < m := by
    obtain ⟨-, y, b, hb, hy, hs, hg⟩ := hu
    refine ⟨y, b, hb, hy, hs, hg, ?_⟩
    simp only [GoodOn, Splits, not_forall, not_infinite] at hg
    obtain ⟨-, v, hv⟩ := hg
    obtain ⟨n, hn⟩ := hv.bddAbove
    exact ⟨v, n + 1, fun k hk hkv ↦ Nat.lt_succ_of_le (hn ⟨hk, hkv⟩)⟩
  choose! y b hb hy hs hg v m hp using hw
  obtain ⟨q, hq⟩ := hU.exists_fiber fun u ↦ (v u, m u)
  have part {B : Set OmegaOne} (hB : B ⊆ {u ∈ bad S A x D P | (v u, m u) = q}) :
      (∀ u ∈ B, u ≤ b u) ∧ Recurrent B y D ∧ ∀ u ∈ B, ∀ d ∈ drops B y D u,
        q.2 ≤ S.level (y u) (b u) d → S.real (b u) (y u) (S.level (y u) (b u) d) ≠ q.1 := by
    have hag : ∀ u ∈ B, AgreeBelow (x u) (y u) u := fun u hu ↦ hy u (hB hu).1
    refine ⟨fun u hu ↦ hb u (hB hu).1, (hA.mono fun u hu ↦ (hB hu).1.1).congr hag,
      fun u hu d hd hn hv ↦ ?_⟩
    rw [← drops_congr hag hu] at hd
    have hq' := (hB hu).2
    refine (hp u (hB hu).1 _ ⟨d, drops_mono (fun u hu ↦ (hB hu).1.1) hd, rfl⟩ ?_).not_ge ?_
    · exact hv.trans (congrArg Prod.fst hq').symm
    · exact (congrArg Prod.snd hq').trans_le hn
  let s (u : OmegaOne) : L := stage (b u) (y u)
  by_cases hone : ∃ e, IsStat {u ∈ {u ∈ bad S A x D P | (v u, m u) = q} | s u = e}
  · obtain ⟨e, he⟩ := hone
    obtain ⟨h₁, h₂, h₃⟩ := part (sep_subset {u ∈ bad S A x D P | (v u, m u) = q} fun u ↦ s u = e)
    obtain ⟨u₀, hu₀⟩ := he.exists_mem
    have hf : Fine S stage e := hu₀.2 ▸ hP _ _ (hs _ hu₀.1.1)
    obtain ⟨A', a', x', D', k, hA', ha', he', hrec, hk⟩ :=
      hS.reflect_stat e q.2 q.1 _ b y D he h₁ (fun u hu ↦ hu.2) h₂ h₃
    obtain ⟨u, ⟨⟨hu, hub⟩, hul⟩, hne, -⟩ :=
      ((hA'.diff (hf A' x' D' hrec)).diff hrec.not_isStat) id
    have hlim : ∀ ξ < u, ∃ d ∈ drops A' x' D' u, ξ < d := by
      by_contra h
      exact hul ⟨hu, h⟩
    refine infinite_image (S := S) (z := x' u) (fun _ ↦ lt_of_mem_drops) hlim hne
        (fun c h₁ h₂ ↦ ?_) (ha' u hu)
      ((finite_Iio k).subset ?_)
    · by_contra hc
      exact hub ⟨hu, x' u, c, h₁, .refl _ _, he' u hu ▸ hS.strict (x' u) h₂, hc⟩
    · rintro _ ⟨d, hd, rfl⟩
      exact hk u hu d hd
  push Not at hone
  obtain ⟨h₁, h₂, h₃⟩ := part subset_rfl
  have hle : ∀ w ∈ {u ∈ bad S A x D P | (v u, m u) = q},
      ¬ IsStat {u ∈ {u ∈ bad S A x D P | (v u, m u) = q} | s u ≤ s w} := by
    intro w hw h
    refine hone (s w) ((h.diff (hP _ _ (hs w hw.1) A x D hA)).mono ?_)
    rintro u ⟨⟨hu, hle⟩, hn⟩
    refine ⟨hu, hle.eq_of_not_lt fun hlt ↦ hn ?_⟩
    exact ⟨hu.1.1, y u, b u, hb u hu.1, hy u hu.1, hlt, hg u hu.1⟩
  obtain ⟨A', a', x', D', hA', ha', hcof, hlow, hgood, hrec, hbad⟩ :=
    hS.climb_stat q.2 q.1 _ b y D hq h₁ hle h₂ h₃
  have hN₁ : ¬ IsStat {u | ∃ w < u, u ∈ {u | w ∈ A' ∧
      u ∈ bad S A' x' D' fun c z ↦ stage c z < stage (a' w) (x' w)}} := fun h ↦ by
    obtain ⟨w, hw⟩ := h.exists_of_diagonal
    have hwA := hw.exists_mem.choose_spec.1
    obtain ⟨u, hu, hle⟩ := hcof w hwA
    refine hP _ _ (hs u hu.1) A' x' D' hrec (hw.mono ?_)
    rintro u' ⟨-, hu', z, c, h₁, h₂, h₃, h₄⟩
    exact ⟨hu', z, c, h₁, h₂, h₃.trans_le hle, h₄⟩
  have hN₂ : ¬ IsStat {u | ∃ w < u, u ∈ {u | w ∈ A' ∧
      u ∈ {u ∈ A' | stage (a' u) (x' u) ≤ stage (a' w) (x' w)}}} := fun h ↦ by
    obtain ⟨w, hw⟩ := h.exists_of_diagonal
    exact hlow w hw.exists_mem.choose_spec.1 (hw.mono fun u hu ↦ hu.2)
  obtain ⟨u, ⟨⟨⟨⟨hu, hu₁⟩, hu₂⟩, hu₃⟩, hu₄⟩, hne, -⟩ :=
    ((((hA'.diff hN₁).diff hN₂).diff hgood).diff hrec.not_isStat) id
  have hlim : ∀ ξ < u, ∃ d ∈ drops A' x' D' u, ξ < d := by
    by_contra h
    exact hu₄ ⟨hu, h⟩
  have hlate (c) (huc : u ≤ c)
      (h : ∀ w ∈ A', w < u → stage (a' w) (x' w) ≤ stage c (x' u)) :
      GoodOn S (drops A' x' D' u) (x' u) c := by
    by_contra hc
    exact hu₃ ⟨hu, x' u, c, huc, .refl _ _, h, hc⟩
  have hinf := infinite_image (S := S) (z := x' u) (fun _ ↦ lt_of_mem_drops) hlim hne
      (fun c h₁ _ ↦ by
    by_cases h : ∀ w ∈ A', w < u → stage (a' w) (x' w) ≤ stage c (x' u)
    · exact hlate c h₁ h
    · push Not at h
      obtain ⟨w, hw, hwu, hlt⟩ := h
      by_contra hc
      exact hu₁ ⟨w, hwu, hw, hu, x' u, c, h₁, .refl _ _, hlt, hc⟩) (ha' u hu)
  obtain ⟨_, ⟨⟨d, hd, rfl⟩, hv⟩, hn⟩ := (hlate _ (ha' u hu) (fun w hw hwu ↦ by
    by_contra h
    exact hu₂ ⟨w, hwu, hw, hu, (not_le.mp h).le⟩) hinf q.1).exists_gt q.2
  exact hbad u hu d hd hn.le hv

variable [WellFoundedLT L]

private theorem fine (hS : IsStaged S stage) (e : L) : Fine S stage e := by
  induction e using WellFoundedLT.induction with
  | ind e ih => exact fun A x D hA ↦ not_isStat_bad_of_fine hS (fun b y h ↦ ih _ h) hA

/-- For some member `u` of a stationary family, each neighbourhood of `x u` contains all branches
which leave `x u` at some place given by an earlier member. -/
theorem Recurrent.exists_hood (hS : IsStaged S stage) (hA : IsStat A) (h : Recurrent A x D) :
    ∃ u ∈ A, ∀ F : Finset OmegaOne, ∃ d ∈ drops A x D u,
      ∀ z : Branch, IsDiff (x u) z d → z ∈ hood S (x u) F := by
  have hb := not_isStat_bad_of_fine hS (P := fun _ _ ↦ True) (fun _ _ _ ↦ fine hS _) h
  obtain ⟨u, ⟨⟨hu, hu₁⟩, hu₂⟩, hne, -⟩ := ((hA.diff hb).diff h.not_isStat) id
  have hlim : ∀ ξ < u, ∃ d ∈ drops A x D u, ξ < d := by
    by_contra h
    exact hu₂ ⟨hu, h⟩
  refine ⟨u, hu, fun F ↦ ?_⟩
  obtain ⟨c, hc⟩ := exists_forall_lt (F.countable_toSet.insert u)
  obtain ⟨_, ⟨d, hd, rfl⟩, -, hF⟩ := isLimitAt_flip (S := S) (z := x u)
      (fun _ ↦ lt_of_mem_drops) hlim hne
    (fun b h₁ _ ↦ by
      by_contra hg
      exact hu₁ ⟨hu, x u, b, h₁, .refl _ _, trivial, hg⟩) (hc u (mem_insert _ _)).le F
    fun b hb ↦ hc b (mem_insert_of_mem _ hb)
  exact ⟨d, hd, fun z hz b hb ↦ (side_congr_of_isDiff hz (isDiff_flip _ d)).trans (hF b hb)⟩

end TopologyByExample.EfimovTree
