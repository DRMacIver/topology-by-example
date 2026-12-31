/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Pairing
public import TopologyByExample.Forcing.HechlerSplitting.Combine
import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# Pairs of generic filters for a finite support iteration

An invariant `T` on pairs of filters is preserved to the end of the iteration if it
is closed at limits and can be maintained at successors. We can prescribe conditions
on both sides subject to a relation `A`. The one-sided cases must be unrestricted,
since the filters must meet dense sets independently at limits.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {γ α ε p q : ZFSet.{u}} {G H : Set ZFSet.{u}}
  {T : ZFSet.{u} → Set ZFSet.{u} → Set ZFSet.{u} → Prop}
  {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A condition belongs to some earlier stage of a limit stage. -/
theorem exists_stage_above (hα : B.Index α) (h0 : γ ∈ α) (hlim : ∀ β ∈ α, insert β β ∈ α)
    (hp : p ∈ fsDomain M.carrier α) : ∃ δ ∈ α, γ ⊆ δ ∧ p ∈ fsDomain M.carrier δ := by
  have hO := B.index_ordinal hα
  have hpd := ((mem_fsDomain_iff_dom_subset (B.index_mem hα) (B.index_mem hα)
    fun _ h ↦ h).mp hp).2
  obtain ⟨β, hβ, hs⟩ := exists_bound_finite_subset_limit hO
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ h0)) hlim hpd
    ((mem_fsDomain (B.index_mem hα)).mp hp).2.2.2
  have aux {δ : ZFSet.{u}} (hδ : δ ∈ α) (h : dom p ⊆ δ) : p ∈ fsDomain M.carrier δ :=
    (mem_fsDomain_iff_dom_subset (B.index_mem (B.index_of_mem hα hδ)) (B.index_mem hα)
      (B.subset_of_mem hα hδ)).mpr ⟨hp, h⟩
  rcases (hO.mem h0).subset_total (hO.mem hβ) with h | h
  exacts [⟨β, hβ, h, aux hβ hs⟩, ⟨γ, h0, fun _ h ↦ h, aux h0 (hs.trans h)⟩]

/-- A generic filter for a limit stage from generic filters for earlier stages. -/
private theorem generic_iUnion (hα : B.Index α) {ε : ℕ → ZFSet.{u}} {K : ℕ → Set ZFSet.{u}}
    (hε : ∀ n, ε n ∈ α) (hmono : ∀ m n, m ≤ n → ε m ⊆ ε n)
    (hK : ∀ n, IsGeneric (B.poset (B.index_of_mem hα (hε n))) (K n))
    (hres : ∀ m n, m ≤ n → B.res (K n) (ε m) = K m)
    (hcof : ∀ p ∈ fsDomain M.carrier α, ∃ n, p ∈ fsDomain M.carrier (ε n))
    (hD : ∀ D ∈ M.carrier, (B.poset hα).IsDense D → ∃ n, ∃ q ∈ D, q ∈ K n) :
    IsGeneric (B.poset hα) (⋃ n, K n) ∧ ∀ n, B.res (⋃ n, K n) (ε n) = K n := by
  have hεi n := B.index_of_mem hα (hε n)
  have hεs n := B.subset_of_mem hα (hε n)
  have hsub {m n : ℕ} (h : m ≤ n) {p : ZFSet.{u}} (hp : p ∈ K m) : p ∈ K n :=
    ((hres m n h).symm ▸ hp : p ∈ B.res (K n) (ε m)).1
  have hdomK {m n : ℕ} (h : m ≤ n) := domain_mono (hεi n) (hεi m) (hmono m n h)
  have hle {n : ℕ} {p q : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (ε n))
      (hq : q ∈ fsDomain M.carrier (ε n)) :
      (B.poset hα).Le p q ↔ (B.poset (hεi n)).Le p q :=
    fsIter_le_iff_of_mem hα (hεi n) (hεs n) hp hq
  refine ⟨⟨⟨fun p hp ↦ ?_, Set.mem_iUnion.mpr ⟨0, (hK 0).one_mem⟩, fun p q hp hq hpq ↦ ?_,
    fun p q hp hq ↦ ?_⟩, fun D hDM hd ↦ ?_⟩, fun n ↦ Set.ext fun p ↦ ⟨fun ⟨hp, hpn⟩ ↦ ?_,
      fun hp ↦ ⟨Set.mem_iUnion.mpr ⟨n, hp⟩, (hK n).subset hp⟩⟩⟩
  · obtain ⟨n, hp⟩ := Set.mem_iUnion.mp hp
    exact domain_mono hα (hεi n) (hεs n) ((hK n).subset hp)
  · obtain ⟨n, hp⟩ := Set.mem_iUnion.mp hp
    obtain ⟨m, hm⟩ := hcof q hq
    have hp' := hsub (le_max_left n m) hp
    have hq' := hdomK (le_max_right n m) hm
    exact Set.mem_iUnion.mpr ⟨max n m, (hK _).upward hp' hq'
      ((hle ((hK _).subset hp') hq').mp hpq)⟩
  · obtain ⟨n, hp⟩ := Set.mem_iUnion.mp hp
    obtain ⟨m, hq⟩ := Set.mem_iUnion.mp hq
    have hp' := hsub (le_max_left n m) hp
    have hq' := hsub (le_max_right n m) hq
    obtain ⟨r, hr, h1, h2⟩ := (hK _).directed hp' hq'
    exact ⟨r, Set.mem_iUnion.mpr ⟨_, hr⟩, (hle ((hK _).subset hr) ((hK _).subset hp')).mpr h1,
      (hle ((hK _).subset hr) ((hK _).subset hq')).mpr h2⟩
  · obtain ⟨n, q, hq, hqn⟩ := hD D hDM hd
    exact ⟨q, Set.mem_iUnion.mpr ⟨n, hqn⟩, hq⟩
  · obtain ⟨m, hp⟩ := Set.mem_iUnion.mp hp
    rcases le_total m n with h | h
    · exact hsub h hp
    · rw [← hres n m h]
      exact ⟨hp, hpn⟩

/-- The local hypotheses for extending two generic filters together above `γ`. -/
structure Coupling (B : Book M) (γ : ZFSet.{u})
    (T : ZFSet.{u} → Set ZFSet.{u} → Set ZFSet.{u} → Prop)
    (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- A condition may be prescribed on either side alone. -/
  single : ∀ α, B.Index α → ∀ p ∈ fsDomain M.carrier α, A α p ∅ ∧ A α ∅ p
  /-- Allowed pairs of conditions restrict to allowed pairs at earlier stages. -/
  narrow : ∀ α β, B.Index α → B.Index β → β ⊆ α → ∀ p q, A α p q →
    A β (restrict p β) (restrict q β)
  /-- At a successor, respect the prescriptions and maintain the invariant. -/
  step : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, γ ⊆ β → ∀ G H,
    IsGeneric (B.poset (B.index_lt hβ)) G → IsGeneric (B.poset (B.index_lt hβ)) H →
    T β G H → ∀ p ∈ fsDomain M.carrier (insert β β), ∀ q ∈ fsDomain M.carrier (insert β β),
      A (insert β β) p q → restrict p β ∈ G → restrict q β ∈ H →
      ∃ L R, IsGeneric (B.poset (B.index_succ hβ)) L ∧ IsGeneric (B.poset (B.index_succ hβ)) R ∧
        B.res L β = G ∧ B.res R β = H ∧ p ∈ L ∧ q ∈ R ∧ T (insert β β) L R
  /-- The invariant holds at a limit if it holds cofinally often. -/
  limit : ∀ α, ∀ hα : B.Index α, (∃ ε ∈ α, γ ⊆ ε) → (∀ β ∈ α, insert β β ∈ α) → ∀ G H,
    IsGeneric (B.poset hα) G → IsGeneric (B.poset hα) H →
    (∀ β ∈ α, ∃ δ ∈ α, β ⊆ δ ∧ T δ (B.res G δ) (B.res H δ)) → T α G H

namespace Coupling

private structure State (B : Book M) (T : ZFSet.{u} → Set ZFSet.{u} → Set ZFSet.{u} → Prop)
    (γ : ZFSet.{u}) (hα : B.Index α) where
  cut : ZFSet.{u}
  left : Set ZFSet.{u}
  right : Set ZFSet.{u}
  mem : cut ∈ α
  lower : γ ⊆ cut
  gl : IsGeneric (B.poset (B.index_of_mem hα mem)) left
  gr : IsGeneric (B.poset (B.index_of_mem hα mem)) right
  inv : T cut left right

/-- Extend a pair of generic filters while maintaining the invariant. -/
theorem extend (h : B.Coupling γ T A) (hα : B.Index α) (hε : B.Index ε)
    (hγε : γ ⊆ ε) (hs : ε ⊆ α)
    (hg : IsGeneric (B.poset hε) G) (hh : IsGeneric (B.poset hε) H) (ht : T ε G H)
    (hp : p ∈ fsDomain M.carrier α) (hq : q ∈ fsDomain M.carrier α) (ha : A α p q)
    (hpg : restrict p ε ∈ G) (hqh : restrict q ε ∈ H) :
    ∃ L R, IsGeneric (B.poset hα) L ∧ IsGeneric (B.poset hα) R ∧
      B.res L ε = G ∧ B.res R ε = H ∧ p ∈ L ∧ q ∈ R ∧ T α L R := by
  induction α using ZFSet.inductionOn generalizing ε G H p q with
  | h α ih =>
    have ho := B.index_ordinal hα
    by_cases hεα : ε ∈ α
    swap
    · obtain rfl := hs.antisymm (((B.index_ordinal hε).notMem_iff_subset ho).mp hεα)
      rw [restrict_eq_self_of_mem_fsDomain (B.index_mem hε) hp] at hpg
      rw [restrict_eq_self_of_mem_fsDomain (B.index_mem hε) hq] at hqh
      exact ⟨G, H, hg, hh, res_self _ hg, res_self _ hh, hpg, hqh, ht⟩
    by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    swap
    · push Not at hlim
      obtain ⟨β, hβ, hn⟩ := hlim
      obtain rfl := eq_succ_of_notMem ho hβ hn
      have hi := B.index_of_mem hα hβ
      have hsub : ε ⊆ β := by
        rcases ZFSet.mem_insert_iff.mp hεα with rfl | h'
        exacts [fun _ h ↦ h, (ho.mem hβ).isTransitive _ h']
      obtain ⟨U, V, hu, hv, h1, h2, hpu, hqv, ht'⟩ :=
        ih β hβ hi hε hγε hsub hg hh ht (restrict_mem_domain hα hi (subset_insert_self β) hp)
          (restrict_mem_domain hα hi (subset_insert_self β) hq)
          (h.narrow _ _ hα hi (subset_insert_self β) _ _ ha)
          (by rwa [restrict_restrict_of_subset hsub]) (by rwa [restrict_restrict_of_subset hsub])
      obtain ⟨L, R, hl, hR, h3, h4, hpl, hqr, t⟩ := h.step β (B.index_subset hα hβ)
        (hγε.trans hsub) U V hu hv ht' p hp q hq ha hpu hqv
      exact ⟨L, R, hl, hR, by rw [← res_res hi hε hsub, h3, h1],
        by rw [← res_res hi hε hsub, h4, h2], hpl, hqr, t⟩
    let St := State B T γ hα
    let le (t s : St) := s.cut ⊆ t.cut ∧ B.res t.left s.cut = s.left ∧ B.res t.right s.cut = s.right
    have refl (s : St) : le s s := ⟨fun _ h ↦ h, res_self _ s.gl, res_self _ s.gr⟩
    have tr (t s r : St) (h1 : le t s) (h2 : le s r) : le t r := by
      have hr := B.index_of_mem hα r.mem
      have hs := B.index_of_mem hα s.mem
      exact ⟨h2.1.trans h1.1, by rw [← res_res hs hr h2.1, h1.2.1, h2.2.1],
        by rw [← res_res hs hr h2.1, h1.2.2, h2.2.2]⟩
    obtain ⟨s₀, hεs, h1, h2, hps, hqs⟩ : ∃ s : St, ε ⊆ s.cut ∧ B.res s.left ε = G ∧
        B.res s.right ε = H ∧ p ∈ s.left ∧ q ∈ s.right := by
      obtain ⟨β, hβ, hεβ, hpβ⟩ := exists_stage_above hα hεα hlim hp
      obtain ⟨δ, hδ, hβδ, hqδ⟩ := exists_stage_above hα hβ hlim hq
      have hi := B.index_of_mem hα hδ
      have hpδ := domain_mono hi (B.index_of_mem hα hβ) hβδ hpβ
      have ha' := h.narrow _ _ hα hi (B.subset_of_mem hα hδ) _ _ ha
      rw [restrict_eq_self_of_mem_fsDomain (B.index_mem hi) hpδ,
        restrict_eq_self_of_mem_fsDomain (B.index_mem hi) hqδ] at ha'
      obtain ⟨U, V, hu, hv, l, r, hu', hv', ht'⟩ := ih δ hδ hi hε hγε
        (hεβ.trans hβδ) hg hh ht hpδ hqδ ha' hpg hqh
      exact ⟨⟨δ, U, V, hδ, hγε.trans (hεβ.trans hβδ), hu, hv, ht'⟩, hεβ.trans hβδ, l, r, hu', hv'⟩
    let Cuts := {x : ZFSet.{u} // x ∈ α}
    let Dense := {D : ZFSet.{u} // D ∈ M.carrier ∧ (B.poset hα).IsDense D}
    let I := Cuts × Dense × Bool
    let side (s : St) (b : Bool) := if b then s.left else s.right
    let hit (i : I) (s : St) := i.1.val ⊆ s.cut ∧ ∃ u ∈ i.2.1.val, u ∈ side s i.2.2
    have task (i : I) (s : St) : ∃ t : St, le t s ∧ hit i t := by
      obtain ⟨⟨β, hβ⟩, ⟨D, hd, hd'⟩, b⟩ := i
      have hi := B.index_of_mem hα s.mem
      have hside : IsGeneric (B.poset hi) (side s b) := by
        cases b
        exacts [s.gr, s.gl]
      have hzero := empty_mem_fsDomain (B.index_mem hα)
      obtain ⟨L, hl, -, heq⟩ := exists_extend hα hi (B.subset_of_mem hα s.mem)
        hside hzero ((restrict_empty_left s.cut).symm ▸ hside.one_mem)
      obtain ⟨u, hu, hud⟩ := hl.meets_dense D hd hd'
      obtain ⟨η, hη, hsη, hβη⟩ : ∃ η ∈ α, s.cut ⊆ η ∧ β ⊆ η := by
        rcases (ho.mem s.mem).subset_total (ho.mem hβ) with l | l
        exacts [⟨β, hβ, l, fun _ h ↦ h⟩, ⟨s.cut, s.mem, fun _ h ↦ h, l⟩]
      obtain ⟨δ, hδ, hηδ, huδ⟩ := exists_stage_above hα hη hlim (hl.subset hu)
      have hi' := B.index_of_mem hα hδ
      have hst := hsη.trans hηδ
      have hr : restrict u s.cut ∈ side s b := heq ▸
        restrict_mem_res hα hi (B.subset_of_mem hα s.mem) hl hu
      have h0 := empty_mem_fsDomain (B.index_mem hi')
      have step {p q : ZFSet.{u}} := ih δ hδ (p := p) (q := q) hi' hi
        s.lower hst s.gl s.gr s.inv
      cases b
      · obtain ⟨U, V, hU, hV, hl, hr, -, hu', t⟩ :=
          step h0 huδ (h.single δ hi' u huδ).2 ((restrict_empty_left s.cut).symm ▸ s.gl.one_mem) hr
        exact ⟨⟨δ, U, V, hδ, s.lower.trans hst, hU, hV, t⟩, ⟨hst, hl, hr⟩,
          hβη.trans hηδ, u, hud, hu'⟩
      · obtain ⟨U, V, hU, hV, hl, hr, hu', -, t⟩ :=
          step huδ h0 (h.single δ hi' u huδ).1 hr ((restrict_empty_left s.cut).symm ▸ s.gr.one_mem)
        exact ⟨⟨δ, U, V, hδ, s.lower.trans hst, hU, hV, t⟩, ⟨hst, hl, hr⟩,
          hβη.trans hηδ, u, hud, hu'⟩
    let all : Dense := ⟨_, (B.poset hα).P_mem, fun u hu ↦
      ⟨u, hu, (B.poset hα).le_refl _ hu⟩⟩
    have : Nonempty I := ⟨⟨ε, hεα⟩, all, true⟩
    have : Countable Cuts := (show {x | x ∈ α}.Countable from M.countable.mono
      fun _ hx ↦ trans (B.index_mem hα) hx).to_subtype
    have : Countable Dense := (show {D | D ∈ M.carrier ∧ (B.poset hα).IsDense D}.Countable
      from M.countable.mono fun _ hx ↦ hx.1).to_subtype
    obtain ⟨s, h0, he, hm⟩ := exists_chain_meeting refl tr hit task s₀
    have cof {β} (hβ : β ∈ α) : ∃ n, β ⊆ (s n).cut := by
      obtain ⟨n, hn, -⟩ := hm (⟨β, hβ⟩, all, true)
      exact ⟨n, hn⟩
    have union (b : Bool) :
        IsGeneric (B.poset hα) (⋃ n, side (s n) b) ∧
          ∀ n, B.res (⋃ n, side (s n) b) (s n).cut = side (s n) b := by
      refine generic_iUnion hα (fun n ↦ (s n).mem) (fun m n h ↦ (he m n h).1)
        (fun n ↦ ?_) (fun m n h ↦ ?_) (fun u hu ↦ ?_) (fun D hd hd' ↦ ?_)
      · cases b
        exacts [(s n).gr, (s n).gl]
      · cases b
        exacts [(he m n h).2.2, (he m n h).2.1]
      · obtain ⟨δ, hδ, -, hδ'⟩ := exists_stage_above hα hεα hlim hu
        obtain ⟨n, hn⟩ := cof hδ
        exact ⟨n, domain_mono (B.index_of_mem hα (s n).mem) (B.index_of_mem hα hδ) hn hδ'⟩
      · obtain ⟨n, -, hm'⟩ := hm (⟨ε, hεα⟩, ⟨D, hd, hd'⟩, b)
        exact ⟨n, hm'⟩
    obtain ⟨hl, hl'⟩ := union true
    obtain ⟨hr, hr'⟩ := union false
    rw [← h0] at hεs h1 h2 hps hqs
    have heq {G} := res_res (G := G) (B.index_of_mem hα (s 0).mem) hε hεs
    refine ⟨_, _, hl, hr, ?_, ?_, Set.mem_iUnion.mpr ⟨0, hps⟩, Set.mem_iUnion.mpr ⟨0, hqs⟩,
      h.limit _ hα ⟨ε, hεα, hγε⟩ hlim _ _ hl hr (fun β hβ ↦ ?_)⟩
    · rw [← heq, hl']
      exact h1
    · rw [← heq, hr']
      exact h2
    · obtain ⟨n, hn⟩ := cof hβ
      refine ⟨_, (s n).mem, hn, ?_⟩
      rw [hl', hr']
      exact (s n).inv

end Coupling
end Book

end TopologyByExample.Forcing
