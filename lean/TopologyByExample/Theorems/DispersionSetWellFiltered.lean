/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Nat.Nth
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# Countable dispersion sets and unique sequential limits force well-filteredness

Let `X` have unique sequential limits and a countable set `D` with totally disconnected
complement. Suppose a filtered family `𝒦` of compact saturated sets has intersection inside an
open set `U` but no member inside `U`. By Zorn's lemma there is a minimal closed set `F ⊆ Uᶜ`
meeting every member of `𝒦`; minimality and filteredness make `F` irreducible.

If `F \ D` were dense in `F`, it would be irreducible, hence connected, hence a single point `x`
with `F` the closure of `x`; since the members of `𝒦` are saturated, each would contain `x`, so
`x ∈ ⋂ 𝒦 ⊆ U`, which is impossible. So some open `O` meets `F` only inside `D`, and by minimality
some member `K₁` meets `F` only inside `O`: the set `C = K₁ ∩ F` is countable and compact.
Enumerate `C` as `c n`; filteredness gives a decreasing sequence of members `Kₙ ⊆ K₁` with
`c n ∉ Kₙ₊₁`, and points `y n ∈ Kₙ₊₁ ∩ F ⊆ C`.

A countable compact set is sequentially compact: if a sequence had no convergent subsequence,
one could shrink to infinite index sets avoiding a neighbourhood of each point in turn, and a
diagonal choice would contradict compactness. So a subsequence of `y` converges to some `z ∈ C`;
each tail lies in the compact set `Kₘ₊₁ ∩ F`, whose own convergent subsequence has the same limit,
so `z` lies in every `Kₘ₊₁`. But `z = c n` for some `n` and `c n ∉ Kₙ₊₁`.

The declarations are in the namespace `TopologyByExample.DispersionSetWellFiltered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.DispersionSetWellFiltered

variable {X : Type*} [TopologicalSpace X]

/-- Along an infinite set of indices, a sequence has a subsequence. -/
theorem tendsto_nth_of_finite {u : ℕ → X} {I : Set ℕ} (hI : I.Infinite) {z : X}
    (h : ∀ W : Set X, IsOpen W → z ∈ W → {i | i ∈ I ∧ u i ∉ W}.Finite) :
    Tendsto (u ∘ Nat.nth (· ∈ I)) atTop (𝓝 z) := by
  have hmono : StrictMono (Nat.nth (· ∈ I)) := Nat.nth_strictMono hI
  refine tendsto_nhds.2 fun W hW hzW ↦ ?_
  have hfin := ((h W hW hzW).preimage hmono.injective.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hfin
  filter_upwards [hfin] with n hn
  by_contra hnW
  exact hn ⟨Nat.nth_mem_of_infinite hI n, hnW⟩

/-- A countable compact set is sequentially compact. -/
theorem exists_tendsto_subseq {S : Set X} (hS : IsCompact S) (hSc : S.Countable) {u : ℕ → X}
    (hu : ∀ n, u n ∈ S) : ∃ z ∈ S, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 z) := by
  classical
  by_contra hcon
  push Not at hcon
  obtain ⟨s, rfl⟩ := hSc.exists_eq_range ⟨u 0, hu 0⟩
  -- every infinite index set and every point give a neighbourhood missed infinitely often
  have hstep : ∀ (I : Set ℕ), I.Infinite → ∀ k, ∃ W : Set X, IsOpen W ∧ s k ∈ W ∧
      {i | i ∈ I ∧ u i ∉ W}.Infinite := by
    intro I hI k
    by_contra h
    push Not at h
    exact hcon (s k) (mem_range_self k) _ (Nat.nth_strictMono hI)
      (tendsto_nth_of_finite hI fun W hW hkW ↦ h W hW hkW)
  choose W hWo hkW hWinf using hstep
  let seq : ℕ → {I : Set ℕ // I.Infinite} := fun n ↦ Nat.rec ⟨univ, infinite_univ⟩
    (fun k I ↦ ⟨_, hWinf I.val I.property k⟩) n
  have hseq : ∀ k,
      (seq (k + 1)).val = {i | i ∈ (seq k).val ∧ u i ∉ W (seq k).val (seq k).property k} :=
    fun k ↦ rfl
  have hanti : ∀ k j, k ≤ j → (seq j).val ⊆ (seq k).val := by
    intro k j hkj
    induction hkj with
    | refl => exact subset_rfl
    | step _ ih => exact fun i hi ↦ ih (by rw [hseq] at hi; exact hi.1)
  choose t ht using fun k ↦ (seq (k + 1)).property.nonempty
  have hmiss : ∀ k j, k ≤ j → u (t j) ∉ W (seq k).val (seq k).property k := by
    intro k j hkj
    have := hanti (k + 1) (j + 1) (by omega) (ht j)
    rw [hseq] at this
    exact this.2
  obtain ⟨T, hT⟩ := hS.elim_finite_subcover (fun k ↦ W (seq k).val (seq k).property k)
    (fun k ↦ hWo _ _ _) fun x ⟨k, hk⟩ ↦ mem_iUnion.2 ⟨k, hk ▸ hkW _ _ k⟩
  obtain ⟨m, hm⟩ : ∃ m, ∀ k ∈ T, k ≤ m := ⟨T.sup id, fun k hk ↦ Finset.le_sup (f := id) hk⟩
  obtain ⟨k, hk, hkm⟩ := mem_iUnion₂.1 (hT (hu (t m)))
  exact hmiss k m (hm k hk) hkm

/-- A space with unique sequential limits and a countable dispersion set is well-filtered. -/
theorem wellFilteredSpace [UniqueSequentialLimitsSpace X] (hD : HasCountableDispersionSet X) :
    WellFilteredSpace X := by
  classical
  obtain ⟨D, hDc, hDtd⟩ := hD.exists_set
  refine ⟨fun 𝒦 hne hdir hK U hU hsub ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  -- closed subsets of `Uᶜ` meeting every member
  let S : Set (Set X) := {F | IsClosed F ∧ F ⊆ Uᶜ ∧ ∀ K ∈ 𝒦, (K ∩ F).Nonempty}
  have hUS : Uᶜ ∈ S := ⟨hU.isClosed_compl, subset_rfl, fun K hK' ↦ by
    obtain ⟨x, hxK, hxU⟩ := not_subset.1 (hcon K hK')
    exact ⟨x, hxK, hxU⟩⟩
  obtain ⟨F, -, hFmin⟩ := zorn_superset_nonempty S (fun c hcS hc hcne ↦ by
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, ?_, fun K hK' ↦ ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    · obtain ⟨F, hF⟩ := hcne
      exact (sInter_subset_of_mem hF).trans (hcS hF).2.1
    · have := (hK K hK').1.inter_iInter_nonempty (fun F : c ↦ (F : Set X))
        (fun F ↦ (hcS F.property).1) fun T ↦ ?_
      · simpa [sInter_eq_iInter] using this
      obtain ⟨F₀, hF₀⟩ := hcne
      obtain ⟨G, hGc, hG⟩ : ∃ G ∈ c, ∀ F ∈ T, G ⊆ (F : Set X) := by
        induction T using Finset.induction_on with
        | empty => exact ⟨F₀, hF₀, by simp⟩
        | insert a T _ ih =>
          obtain ⟨G, hGc, hG⟩ := ih
          rcases hc.total hGc a.property with h | h
          · exact ⟨G, hGc, fun F hF ↦ by
              rcases Finset.mem_insert.1 hF with rfl | hF
              · exact h
              · exact hG F hF⟩
          · exact ⟨a, a.property, fun F hF ↦ by
              rcases Finset.mem_insert.1 hF with rfl | hF
              · exact subset_rfl
              · exact h.trans (hG F hF)⟩
      obtain ⟨x, hxK, hxG⟩ := (hcS hGc).2.2 K hK'
      exact ⟨x, hxK, mem_iInter₂.2 fun F hF ↦ hG F hF hxG⟩) Uᶜ hUS
  obtain ⟨hFc, hFsub, hFmeet⟩ := hFmin.prop
  have hmin : ∀ G, IsClosed G → G ⊆ F → (∀ K ∈ 𝒦, (K ∩ G).Nonempty) → G = F :=
    fun G hG hGF hGm ↦ hFmin.eq_of_subset ⟨hG, hGF.trans hFsub, hGm⟩ hGF
  -- a closed proper subset of `F` misses some member
  have hmiss : ∀ G, IsClosed G → G ⊆ F → G ≠ F → ∃ K ∈ 𝒦, K ∩ G = ∅ := by
    intro G hG hGF hne'
    by_contra h
    push Not at h
    exact hne' (hmin G hG hGF h)
  obtain ⟨K₀, hK₀⟩ := hne
  have hFne : F.Nonempty := (hFmeet K₀ hK₀).mono inter_subset_right
  -- points of `F` lie outside `⋂ 𝒦`
  have hout : ∀ x ∈ F, ∃ K ∈ 𝒦, x ∉ K := by
    intro x hx
    by_contra h
    push Not at h
    exact hFsub hx (hsub (mem_sInter.2 h))
  -- some open set meets `F` only inside `D`
  have hO : ∃ O : Set X, IsOpen O ∧ (O ∩ F).Nonempty ∧ O ∩ F ⊆ D := by
    by_contra h
    push Not at h
    have hdense : F ⊆ closure (F \ D) := fun y hy ↦ mem_closure_iff.2 fun O hO hyO ↦ by
      obtain ⟨z, ⟨hzO, hzF⟩, hzD⟩ := not_subset.1 (h O hO ⟨y, hyO, hy⟩)
      exact ⟨z, hzO, hzF, hzD⟩
    have hcl : closure (F \ D) = F :=
      (closure_minimal sdiff_subset hFc).antisymm hdense
    have hirr : IsPreirreducible F := by
      intro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
      by_contra huv
      rw [not_nonempty_iff_eq_empty] at huv
      obtain ⟨K₁, hK₁, h₁⟩ := hmiss (F \ u) (hFc.sdiff hu) sdiff_subset
        fun h' ↦ (h'.symm ▸ haF : a ∈ F \ u).2 hau
      obtain ⟨K₂, hK₂, h₂⟩ := hmiss (F \ v) (hFc.sdiff hv) sdiff_subset
        fun h' ↦ (h'.symm ▸ hbF : b ∈ F \ v).2 hbv
      obtain ⟨K₃, hK₃, h₃₁, h₃₂⟩ := hdir K₁ hK₁ K₂ hK₂
      obtain ⟨z, hzK, hzF⟩ := hFmeet K₃ hK₃
      have hzu : z ∈ u := by
        by_contra hzu
        exact (eq_empty_iff_forall_notMem.1 h₁) z ⟨h₃₁ hzK, hzF, hzu⟩
      have hzv : z ∈ v := by
        by_contra hzv
        exact (eq_empty_iff_forall_notMem.1 h₂) z ⟨h₃₂ hzK, hzF, hzv⟩
      exact (eq_empty_iff_forall_notMem.1 huv) z ⟨hzF, hzu, hzv⟩
    have hirr' : IsPreirreducible (F \ D) := by
      rw [← isPreirreducible_iff_closure, hcl]; exact hirr
    have hsing := hDtd (F \ D) (fun x hx ↦ hx.2) hirr'.isPreconnected
    obtain ⟨y, hyF⟩ := hFne
    have hnd : (F \ D).Nonempty := by
      by_contra hnd
      rw [not_nonempty_iff_eq_empty] at hnd
      rw [hnd, closure_empty] at hcl
      rw [← hcl] at hyF
      exact hyF
    obtain ⟨x, hx⟩ := hnd
    have hFx : F = closure {x} := by
      rw [← hcl]
      congr 1
      exact hsing.eq_singleton_of_mem hx
    obtain ⟨K, hK', hxK⟩ := hout x hx.1
    obtain ⟨w, hwK, hwF⟩ := hFmeet K hK'
    rw [hFx] at hwF
    refine hxK ?_
    rw [← (hK K hK').2]
    intro W ⟨hW, hKW⟩
    obtain ⟨_, hxW, rfl⟩ := mem_closure_iff.1 hwF W hW (hKW hwK)
    exact hxW
  obtain ⟨O, hOo, hOne, hOD⟩ := hO
  obtain ⟨K₁, hK₁, h₁⟩ := hmiss (F \ O) (hFc.sdiff hOo) sdiff_subset fun h' ↦ by
    obtain ⟨a, haO, haF⟩ := hOne
    exact (h'.symm ▸ haF : a ∈ F \ O).2 haO
  set C := K₁ ∩ F
  have hCsub : C ⊆ D := fun x ⟨hxK, hxF⟩ ↦ hOD ⟨by
    by_contra hxO
    exact (eq_empty_iff_forall_notMem.1 h₁) x ⟨hxK, hxF, hxO⟩, hxF⟩
  have hCc : C.Countable := hDc.mono hCsub
  obtain ⟨c, hc⟩ := hCc.exists_eq_range (hFmeet K₁ hK₁)
  -- a decreasing sequence of members excluding the points of `C` one by one
  have hnext : ∀ A ∈ 𝒦, ∀ n, ∃ B ∈ 𝒦, B ⊆ A ∧ c n ∉ B := by
    intro A hA n
    have hcn : c n ∈ C := hc ▸ mem_range_self n
    obtain ⟨K, hK', hcK⟩ := hout (c n) hcn.2
    obtain ⟨B, hB, hBA, hBK⟩ := hdir A hA K hK'
    exact ⟨B, hB, hBA, fun h ↦ hcK (hBK h)⟩
  choose nxt hnxt hnxtA hnxtc using hnext
  let seq : ℕ → {K // K ∈ 𝒦} := fun n ↦ Nat.rec ⟨K₁, hK₁⟩ (fun k A ↦ ⟨_, hnxt A.val A.property k⟩) n
  have hseq : ∀ k, (seq (k + 1)).val = nxt (seq k).val (seq k).property k := fun k ↦ rfl
  have hanti : ∀ k j, k ≤ j → (seq j).val ⊆ (seq k).val := by
    intro k j hkj
    induction hkj with
    | refl => exact subset_rfl
    | step _ ih => exact fun i hi ↦ ih (by rw [hseq] at hi; exact hnxtA _ _ _ hi)
  have hexcl : ∀ n, c n ∉ (seq (n + 1)).val := fun n ↦ by
    rw [hseq]; exact hnxtc _ _ _
  let Q : ℕ → Set X := fun n ↦ (seq (n + 1)).val ∩ F
  have hQC : ∀ n, Q n ⊆ C := fun n x ⟨hx, hxF⟩ ↦ ⟨hanti 0 (n + 1) (by omega) hx, hxF⟩
  have hQcpt : ∀ n, IsCompact (Q n) := fun n ↦ (hK _ (seq (n + 1)).property).1.inter_right hFc
  choose y hy using fun n ↦ hFmeet _ (seq (n + 1)).property
  have hyQ : ∀ n, y n ∈ Q n := hy
  have hCcpt : IsCompact C := (hK K₁ hK₁).1.inter_right hFc
  obtain ⟨z, hzC, φ, hφ, hyz⟩ := exists_tendsto_subseq hCcpt hCc fun n ↦ hQC n (hyQ n)
  have hzQ : ∀ m, z ∈ Q m := by
    intro m
    have hw : ∀ k, (y ∘ φ) (k + m) ∈ Q m := fun k ↦ by
      have h1 : m ≤ φ (k + m) := (Nat.le_add_left m k).trans (hφ.id_le _)
      exact ⟨hanti (m + 1) (φ (k + m) + 1) (by omega) (hyQ _).1, (hyQ _).2⟩
    obtain ⟨z', hz'Q, ψ, hψ, hz'⟩ := exists_tendsto_subseq (hQcpt m)
      ((hCc.mono (hQC m))) hw
    have : Tendsto ((y ∘ φ) ∘ (fun k ↦ k + m) ∘ ψ) atTop (𝓝 z) :=
      (hyz.comp (tendsto_add_atTop_nat m)).comp hψ.tendsto_atTop
    rw [UniqueSequentialLimitsSpace.eq_of_tendsto this hz']
    exact hz'Q
  obtain ⟨n, rfl⟩ : z ∈ range c := hc ▸ hzC
  exact hexcl n (hzQ n).1

end TopologyByExample.DispersionSetWellFiltered
