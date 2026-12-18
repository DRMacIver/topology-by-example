/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer006
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer007`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1292/Convergence.lean
section _Consolidated_001

/-!
# Dow's key lemma: the sequential derived set is idempotent

Fix a `DowScale` `g`. Dow's topology `τ_g` on finite sequences has as subbase the cones `[s]`,
their complements and the sets `U (g α)`. Convergence of a set `I` of sequences to `t` in `τ_g`
(every neighbourhood of `t` contains all but finitely many members of `I`) is the subbase
condition `Conv0`. For a set `A`, `Lim0 A` is `A` together with all limits of infinite subsets
of `A` (Dow's `A^(1)`, Definition 3.3).

The main result is `Lim0_Lim0`: `Lim0 (Lim0 A) ⊆ Lim0 A` (Dow's Lemma 3.4). We follow Dow's
proof in A. Dow, `π`-weight and the Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61
(preprint read in full), with minor reorganisation: we bound all thresholds below an index at
once (by smallness of initial segments) instead of choosing coherent thresholds, the recursion
need not produce increasing indices, and the property of `U (g β)` used for indices above the
supremum is `mem_U_of_idx_lt`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

/-- A property eventually true on `ℕ` fails only finitely often. -/
theorem finite_of_eventually {p : ℕ → Prop} (h : ∀ᶠ n in atTop, p n) : {n | ¬ p n}.Finite := by
  rw [← Nat.cofinite_eq_atTop] at h
  exact Filter.eventually_cofinite.1 h

/-- A property failing only finitely often on `ℕ` is eventually true. -/
theorem eventually_of_finite {p : ℕ → Prop} (h : {n | ¬ p n}.Finite) : ∀ᶠ n in atTop, p n := by
  rw [← Nat.cofinite_eq_atTop]
  exact Filter.eventually_cofinite.2 h

/-- A recursion producing a decreasing chain of infinite sets of naturals with labels. -/
theorem exists_chain {β : Type*} (b0 : β) (P : β → β → Set ℕ → Prop)
    (step : ∀ b (L : Set ℕ), L.Infinite → ∃ b' L', L'.Infinite ∧ L' ⊆ L ∧ P b b' L') :
    ∃ (a : ℕ → β) (L : ℕ → Set ℕ), (∀ ℓ, (L ℓ).Infinite) ∧
      ∀ ℓ, L (ℓ + 1) ⊆ L ℓ ∧ P (a ℓ) (a (ℓ + 1)) (L (ℓ + 1)) := by
  choose! nb nL hinf hsub hP using step
  let s : ℕ → β × Set ℕ := fun ℓ ↦
    Nat.rec (b0, univ) (fun _ p ↦ (nb p.fst p.snd, nL p.fst p.snd)) ℓ
  have hs : ∀ ℓ, (s ℓ).snd.Infinite := by
    intro ℓ
    induction ℓ with
    | zero => exact infinite_univ
    | succ ℓ ih => exact hinf _ _ ih
  exact ⟨fun ℓ ↦ (s ℓ).fst, fun ℓ ↦ (s ℓ).snd, hs, fun ℓ ↦ ⟨hsub _ _ (hs ℓ), hP _ _ (hs ℓ)⟩⟩

/-- A strictly increasing diagonal sequence through a decreasing chain of infinite sets. -/
theorem exists_diag (L : ℕ → Set ℕ) (hinf : ∀ ℓ, (L ℓ).Infinite)
    (hanti : ∀ ℓ, L (ℓ + 1) ⊆ L ℓ) :
    ∃ n : ℕ → ℕ, StrictMono n ∧ ∀ ℓ m, ℓ ≤ m → n m ∈ L ℓ := by
  choose nx hnx hlt using fun ℓ (a : ℕ) ↦ (hinf ℓ).exists_gt a
  let n : ℕ → ℕ := fun ℓ ↦ Nat.rec (nx 0 0) (fun ℓ x ↦ nx (ℓ + 1) x) ℓ
  have hanti' : Antitone L := antitone_nat_of_succ_le hanti
  refine ⟨n, strictMono_nat_of_lt_succ fun ℓ ↦ hlt (ℓ + 1) (n ℓ), fun ℓ m hlm ↦ hanti' hlm ?_⟩
  cases m with
  | zero => exact hnx 0 0
  | succ m => exact hnx (m + 1) (n m)

variable {ι : Type*} [LinearOrder ι] (D : DowScale ι)

/-- Convergence of a set `I` of sequences to `t` in Dow's topology `τ_g`, phrased through its
subbase (cones, complements of cones, and the sets `U (g α)`). -/
structure Conv0 (I : Set (List ℕ)) (t : List ℕ) : Prop where
  cone_of_suffix : ∀ s, s <:+ t → (I \ cone s).Finite
  not_cone : ∀ s, ¬ s <:+ t → (I ∩ cone s).Finite
  U_mem : ∀ α, t ∈ U (D.g α) → (I \ U (D.g α)).Finite

/-- Dow's `A^(1)`: the points of `A` and the `τ_g`-limits of infinite subsets of `A`. -/
def Lim0 (A : Set (List ℕ)) : Set (List ℕ) :=
  {t | t ∈ A ∨ ∃ I ⊆ A, I.Infinite ∧ Conv0 D I t}

variable {D}

/-- Subsets of convergent sets converge. -/
theorem Conv0.mono {I J : Set (List ℕ)} {t : List ℕ} (h : Conv0 D I t) (hJ : J ⊆ I) :
    Conv0 D J t :=
  ⟨fun s hs ↦ (h.cone_of_suffix s hs).subset (sdiff_subset_sdiff_left hJ),
   fun s hs ↦ (h.not_cone s hs).subset (inter_subset_inter_left _ hJ),
   fun α hα ↦ (h.U_mem α hα).subset (sdiff_subset_sdiff_left hJ)⟩

/-- `τ_g` is down-sequential: initial segments of a convergent set converge (Lemma 3.2). -/
theorem Conv0.down {I : Set (List ℕ)} {t : List ℕ} (h : Conv0 D I t) :
    Conv0 D (down I) t := by
  refine ⟨fun s hs ↦ ?_, fun s hs ↦ ?_, fun α hα ↦ ?_⟩
  · refine ((finite_suffixes t).union
      (down_finite (h.cone_of_suffix t (List.suffix_refl t)))).subset ?_
    rintro u ⟨⟨x, hx, hux⟩, hus⟩
    by_cases hxt : t <:+ x
    · left
      rcases List.suffix_or_suffix_of_suffix hux hxt with h1 | h1
      · exact h1
      · exact absurd (hs.trans h1) hus
    · right
      exact ⟨x, ⟨hx, hxt⟩, hux⟩
  · refine (down_finite (h.not_cone s hs)).subset ?_
    rintro u ⟨⟨x, hx, hux⟩, hsu⟩
    exact ⟨x, ⟨hx, (mem_cone.mp hsu).trans hux⟩, hux⟩
  · refine (down_finite (h.U_mem α hα)).subset ?_
    rintro u ⟨⟨x, hx, hux⟩, huU⟩
    exact ⟨x, ⟨hx, fun hxU ↦ huU (mem_U_of_suffix hxU hux)⟩, hux⟩

/-- The immediate successors of `t` converge to `t` in `τ_g`. -/
theorem conv0_cons (t : List ℕ) : Conv0 D (range (· :: t)) t := by
  refine ⟨fun s hs ↦ ?_, fun s hs ↦ ?_, fun α hα ↦ ?_⟩
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨j, rfl⟩, hx⟩
    exact hx (hs.trans (List.suffix_cons j t))
  · refine (finite_singleton s).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hx⟩
    rcases List.suffix_cons_iff.mp hx with h | h
    · exact h.symm
    · exact absurd h hs
  · refine (finite_singleton ((D.g α (idx t) + 1) :: t)).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hx⟩
    obtain ⟨u, hu⟩ : j :: t ∈ W (D.g α) := not_not.mp hx
    rcases List.suffix_cons_iff.mp hu with h | h
    · obtain ⟨h1, rfl⟩ := List.cons.inj h
      rw [h1]
      rfl
    · exact absurd ⟨u, h⟩ hα

/-- `A ⊆ A^(1)`. -/
theorem subset_Lim0 (A : Set (List ℕ)) : A ⊆ Lim0 D A := fun _ h ↦ Or.inl h

/-- Limits of infinite subsets of `A` lie in `A^(1)`. -/
theorem mem_Lim0_of {A I : Set (List ℕ)} {t : List ℕ} (hIA : I ⊆ A) (hI : I.Infinite)
    (h : Conv0 D I t) : t ∈ Lim0 D A :=
  Or.inr ⟨I, hIA, hI, h⟩

/-- Cones are closed for `τ_g`-limits. -/
theorem Lim0_subset_cone {A : Set (List ℕ)} {s : List ℕ} (hA : A ⊆ cone s) :
    Lim0 D A ⊆ cone s := by
  rintro t (ht | ⟨I, hIA, hIinf, hI⟩)
  · exact hA ht
  · by_contra hst
    exact hIinf ((hI.not_cone s hst).subset fun y hy ↦ ⟨hy, hA (hIA hy)⟩)

/-- The combinatorial core of Dow's Lemma 3.4. Given infinite sets `I n ⊆ A` lying above
distinct immediate successors `t⌢j n` of `t`, such that for each `α` with `t ∈ U (g α)` almost
every `I n` is almost contained in `U (g α)`, some infinite subset of `A` converges to `t`. -/
theorem exists_conv0_of_branches [WellFoundedLT ι] [Nonempty ι] {A : Set (List ℕ)}
    {t : List ℕ} (j : ℕ → ℕ) (hj : Function.Injective j) (I : ℕ → Set (List ℕ))
    (hIA : ∀ n, I n ⊆ A) (hIinf : ∀ n, (I n).Infinite) (hIcone : ∀ n, I n ⊆ cone (j n :: t))
    (hgood : ∀ α, t ∈ U (D.g α) → ∀ᶠ n in atTop, (I n \ U (D.g α)).Finite) :
    ∃ J ⊆ A, J.Infinite ∧ Conv0 D J t := by
  classical
  set k : ℕ → ℕ := fun n ↦ idx (j n :: t) with hk_def
  have hk : Function.Injective k := fun a b h ↦ hj (List.cons.inj (idx_injective h)).1
  -- thresholds `f β n` beyond which `I n` lies in `U (g β)`
  have hthr : ∀ β n, ∃ c : ℕ, (I n \ U (D.g β)).Finite →
      ∀ y ∈ I n, c ≤ idx y → y ∈ U (D.g β) := by
    intro β n
    by_cases hfin : (I n \ U (D.g β)).Finite
    · obtain ⟨c, hc⟩ := (hfin.image idx).bddAbove
      refine ⟨c + 1, fun _ y hy hcy ↦ ?_⟩
      by_contra hyU
      have := hc (mem_image_of_mem idx ⟨hy, hyU⟩)
      omega
    · exact ⟨0, fun h ↦ absurd h hfin⟩
  choose f hf using hthr
  have hgood' : ∀ β, t ∈ U (D.g β) →
      ∀ᶠ n in atTop, ∀ y ∈ I n, f β n ≤ idx y → y ∈ U (D.g β) :=
    fun β hβ ↦ (hgood β hβ).mono fun n hn ↦ hf β n hn
  -- bounds of all thresholds below an index
  choose F hF using fun α ↦ D.small α f
  let Q : ι → (ℕ → ℕ) → ℕ → Prop := fun α lo n ↦
    ∃ y ∈ I n, lo n ≤ idx y ∧ idx y < D.g α (k n)
  have step : ∀ (lo : ℕ → ℕ) (L : Set ℕ), L.Infinite →
      ∃ α, {n | n ∈ L ∧ Q α lo n}.Infinite := by
    intro lo L hL
    choose y hyI hy using fun n ↦ exists_le_idx (hIinf n) (lo n)
    obtain ⟨α, hα⟩ := D.exists_infinite_le L hL hk (fun n ↦ idx (y n) + 1)
    refine ⟨α, Set.Infinite.mono ?_ hα⟩
    rintro n ⟨hn, hle⟩
    exact ⟨hn, y n, hyI n, hy n, hle⟩
  obtain ⟨a, L, hLinf, hL⟩ := exists_chain (Classical.arbitrary ι)
    (fun α α' L' ↦ ∀ n ∈ L', Q α' (F α) n)
    (fun α L hL ↦ by
      obtain ⟨α', hα'⟩ := step (F α) L hL
      exact ⟨α', _, hα', fun n hn ↦ hn.1, fun n hn ↦ hn.2⟩)
  obtain ⟨n, hnmono, hnL⟩ := exists_diag L hLinf (fun ℓ ↦ (hL ℓ).1)
  obtain ⟨μ, haμ, hμ⟩ := D.exists_lub a
  -- the selected points: maximal index below `g μ (k (n ℓ))`
  have hsel : ∀ ℓ, ∃ e ∈ I (n ℓ), ∀ y ∈ I (n ℓ), idx y < D.g μ (k (n ℓ)) →
      idx e < D.g μ (k (n ℓ)) ∧ idx y ≤ idx e := by
    intro ℓ
    by_cases hne : ({y | y ∈ I (n ℓ) ∧ idx y < D.g μ (k (n ℓ))}).Nonempty
    · have hfin : {y | y ∈ I (n ℓ) ∧ idx y < D.g μ (k (n ℓ))}.Finite :=
        (finite_idx_lt (D.g μ (k (n ℓ)))).subset fun y hy ↦ hy.2
      obtain ⟨e, ⟨he, helt⟩, hmax⟩ := Set.exists_max_image _ idx hfin hne
      exact ⟨e, he, fun y hy hylt ↦ ⟨helt, hmax y ⟨hy, hylt⟩⟩⟩
    · obtain ⟨e, he⟩ := (hIinf (n ℓ)).nonempty
      exact ⟨e, he, fun y hy hylt ↦ absurd ⟨y, hy, hylt⟩ hne⟩
  choose e heI he using hsel
  have hecone : ∀ ℓ, j (n ℓ) :: t <:+ e ℓ := fun ℓ ↦ hIcone _ (heI ℓ)
  have hjn : Function.Injective (fun ℓ ↦ j (n ℓ)) := hj.comp hnmono.injective
  have heinj : Function.Injective e := fun ℓ ℓ' h ↦
    hjn (eq_of_cons_suffix (hecone ℓ) (h ▸ hecone ℓ'))
  have hkn : Tendsto (fun ℓ ↦ k (n ℓ)) atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hk.comp hnmono.injective).tendsto_cofinite
  have hnt : Tendsto n atTop atTop := hnmono.tendsto_atTop
  have E3 : ∀ m, ∀ᶠ ℓ in atTop, F (a m) (n ℓ) ≤ idx (e ℓ) ∧ idx (e ℓ) < D.g μ (k (n ℓ)) := by
    intro m
    filter_upwards [eventually_ge_atTop (m + 1),
      hkn.eventually (D.le _ _ (haμ (m + 1)))] with ℓ hℓ hle
    obtain ⟨y, hy, hlo, hhi⟩ := (hL m).2 (n ℓ) (hnL (m + 1) ℓ hℓ)
    obtain ⟨h1, h2⟩ := he ℓ y hy (hhi.trans_le hle)
    exact ⟨hlo.trans h2, h1⟩
  have heU : ∀ β, t ∈ U (D.g β) → ∀ᶠ ℓ in atTop, e ℓ ∈ U (D.g β) := by
    intro β hβ
    rcases lt_or_ge β μ with hlt | hge
    · obtain ⟨m, hm⟩ := hμ β hlt
      filter_upwards [E3 m, hnt.eventually (hF (a m) β hm), hnt.eventually (hgood' β hβ)]
        with ℓ h3 h1 h2
      exact h2 _ (heI ℓ) (h1.trans h3.1)
    · have hfin : {ℓ | ¬ j (n ℓ) ≠ D.g β (idx t) + 1}.Finite :=
        ((finite_singleton (D.g β (idx t) + 1)).preimage hjn.injOn).subset
          fun ℓ hℓ ↦ not_not.mp hℓ
      filter_upwards [E3 0, hkn.eventually (D.le _ _ hge), eventually_of_finite hfin]
        with ℓ h3 h1 hne
      exact mem_U_of_idx_lt (D.mono β) hβ hne (hecone ℓ) (h3.2.trans_le h1)
  refine ⟨range e, ?_, infinite_range_of_injective heinj,
    ⟨fun s hs ↦ ?_, fun s hs ↦ ?_, fun β hβ ↦ ?_⟩⟩
  · rintro _ ⟨ℓ, rfl⟩
    exact hIA _ (heI ℓ)
  · refine finite_empty.subset ?_
    rintro _ ⟨⟨ℓ, rfl⟩, hns⟩
    exact hns (hs.trans ((List.suffix_cons _ t).trans (hecone ℓ)))
  · by_cases hts : t <:+ s
    · obtain ⟨b, hb⟩ := exists_cons_suffix hts (fun h ↦ hs (by rw [h]))
      refine (((finite_singleton b).preimage hjn.injOn).image e).subset ?_
      rintro _ ⟨⟨ℓ, rfl⟩, hsl⟩
      exact ⟨ℓ, eq_of_cons_suffix (hecone ℓ) (hb.trans hsl), rfl⟩
    · refine finite_empty.subset ?_
      rintro _ ⟨⟨ℓ, rfl⟩, hsl⟩
      rcases List.suffix_or_suffix_of_suffix (mem_cone.mp hsl)
          ((List.suffix_cons _ t).trans (hecone ℓ)) with h | h
      · exact hs h
      · exact hts h
  · refine ((finite_of_eventually (heU β hβ)).image e).subset ?_
    rintro _ ⟨⟨ℓ, rfl⟩, hℓ⟩
    exact ⟨ℓ, hℓ, rfl⟩

/-- Dow's Lemma 3.4: `(A^(1))^(1) = A^(1)` for the topology `τ_g`. -/
theorem Lim0_Lim0 [WellFoundedLT ι] [Nonempty ι] (A : Set (List ℕ)) :
    Lim0 D (Lim0 D A) ⊆ Lim0 D A := by
  classical
  rintro t (ht | ⟨J, hJA, hJinf, hJ⟩)
  · exact ht
  by_cases hJA' : (J ∩ A).Infinite
  · exact mem_Lim0_of inter_subset_right hJA' (hJ.mono inter_subset_left)
  set J1 : Set (List ℕ) := {x | x ∈ J ∧ t <:+ x ∧ x ∉ A ∧ x ≠ t} with hJ1
  have hJ1inf : J1.Infinite := by
    have hfin : (J \ J1).Finite := by
      refine ((hJ.cone_of_suffix t (List.suffix_refl t)).union
        ((not_infinite.mp hJA').union (finite_singleton t))).subset ?_
      rintro x ⟨hxJ, hx⟩
      by_cases h1 : t <:+ x
      · by_cases h2 : x ∈ A
        · exact Or.inr (Or.inl ⟨hxJ, h2⟩)
        · by_cases h3 : x = t
          · exact Or.inr (Or.inr h3)
          · exact absurd ⟨hxJ, h1, h2, h3⟩ hx
      · exact Or.inl ⟨hxJ, h1⟩
    exact Set.Infinite.mono (fun x (hx : x ∈ J \ (J \ J1)) ↦ not_not.mp fun h ↦ hx.2 ⟨hx.1, h⟩)
      (hJinf.sdiff hfin)
  have hlim : ∀ x ∈ J1, ∃ Ix ⊆ A, Ix.Infinite ∧ Conv0 D Ix x := by
    intro x hx
    rcases hJA hx.1 with h | h
    · exact absurd h hx.2.2.1
    · exact h
  choose! Ix hIxA hIxinf hIx using hlim
  have hbr : ∀ x ∈ J1, ∃ b, b :: t <:+ x := fun x hx ↦ exists_cons_suffix hx.2.1 hx.2.2.2
  choose! br hbr using hbr
  have hBinf : (br '' J1).Infinite := by
    intro hfin
    apply hJ1inf
    refine (hfin.biUnion fun b _ ↦ hJ.not_cone (b :: t) (not_cons_suffix_self b t)).subset ?_
    intro x hx
    exact mem_biUnion (mem_image_of_mem br hx) ⟨hx.1, hbr x hx⟩
  obtain ⟨j, hj, hjB⟩ : ∃ j : ℕ → ℕ, Function.Injective j ∧ ∀ m, j m ∈ br '' J1 :=
    ⟨fun m ↦ (hBinf.natEmbedding _ m : ℕ),
      fun a b h ↦ (hBinf.natEmbedding _).injective (Subtype.ext h),
      fun m ↦ (hBinf.natEmbedding _ m).property⟩
  choose x hxJ1 hxbr using hjB
  have hjx : ∀ m, j m :: t <:+ x m := fun m ↦ by
    rw [← hxbr m]
    exact hbr _ (hxJ1 m)
  have hxinj : Function.Injective x := fun a b h ↦ hj (by rw [← hxbr a, ← hxbr b, h])
  obtain ⟨J', hJ'A, hJ'inf, hJ'⟩ := exists_conv0_of_branches (D := D) (A := A) (t := t) j hj
    (fun m ↦ Ix (x m) ∩ cone (x m))
    (fun m ↦ inter_subset_left.trans (hIxA _ (hxJ1 m)))
    (fun m ↦ by
      have h1 := hIxinf _ (hxJ1 m)
      have h2 := (hIx _ (hxJ1 m)).cone_of_suffix (x m) (List.suffix_refl _)
      exact Set.Infinite.mono
        (fun y (hy : y ∈ Ix (x m) \ (Ix (x m) \ cone (x m))) ↦
          ⟨hy.1, not_not.mp fun h ↦ hy.2 ⟨hy.1, h⟩⟩) (h1.sdiff h2))
    (fun m y hy ↦ (hjx m).trans hy.2)
    (fun α hα ↦ by
      have hfin : {m | ¬ x m ∈ U (D.g α)}.Finite :=
        ((hJ.U_mem α hα).preimage hxinj.injOn).subset fun m hm ↦ ⟨(hxJ1 m).1, hm⟩
      exact (eventually_of_finite hfin).mono fun m hm ↦
        ((hIx _ (hxJ1 m)).U_mem α hm).subset (sdiff_subset_sdiff_left inter_subset_left))
  exact mem_Lim0_of hJ'A hJ'inf hJ'

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end

end _Consolidated_001
