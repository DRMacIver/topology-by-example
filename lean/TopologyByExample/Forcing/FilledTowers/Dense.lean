/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Merge
public import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.FilledTowers.Exists
import TopologyByExample.Forcing.Square.Closure

/-!
# Normal conditions are dense

Every condition of the iteration has a stronger normal condition whose height is as large as we
like. The proof is by induction on the length. If a condition of the last tower forcing has
nonempty promises, the permutation of an earlier stage keeps them. Add this stage to the support
and use its stem to continue the last stem. For a free last coordinate keep its value and, if
the coordinate is nonzero, add the last stage of `D.T` before it to the support.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {α γ p : ZFSet.{u}} {n k : ℕ}

/-- The support of a condition can be enlarged. -/
theorem exists_larger (ht : IsTower D B) (hα : B.Index α) (hp : p ∈ fsDomain N.carrier α)
    {S : Set ZFSet.{u}} (hS : S.Finite) (hSα : S ⊆ {x | x ∈ α}) :
    ∃ q ∈ fsDomain N.carrier α, (B.poset hα).Le q p ∧ dom p ⊆ dom q ∧ ∀ γ ∈ S, γ ∈ dom q := by
  classical
  obtain ⟨-, hpf, hps, hpa⟩ := cond_spec hα hp
  let a (γ : ZFSet.{u}) : ZFSet.{u} := if γ ∈ dom p then apply p γ else ∅
  have ha {γ : ZFSet.{u}} (h : γ ∈ dom p) : a γ = apply p γ := ite_eq_left h
  obtain ⟨q, hq, hd, hqa⟩ := exists_cond (S := {γ | γ ∈ dom p ∨ γ ∈ S}) hα (hpf.union hS)
    (fun γ hγ ↦ hγ.elim (fun h ↦ hps h) fun h ↦ hSα h) a fun γ _ ↦ by
      by_cases h : γ ∈ dom p
      · exact ha h ▸ (hpa γ h).1
      · rw [show a γ = ∅ from ite_eq_right h]
        exact omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hpq : dom p ⊆ dom q := fun γ hγ ↦ (hd γ).mpr (.inl hγ)
  refine ⟨q, hq, le_of_rel hα ht hq hp hpq fun γ hγ _ K hK _ ↦ ?_, hpq,
    fun γ hγ ↦ (hd γ).mpr (.inr hγ)⟩
  rw [hqa γ (.inl hγ), ha hγ]
  exact Rel'.refl hK (hpa γ hγ).1

/-- The induction step: a normal condition below the restriction of `p` to its last coordinate `γ`
which can be extended to a normal condition below `p`. -/
private theorem step (ok : D.Ok N.carrier) (ht : IsTower D B) (hγ : γ ∈ aleph2In N.carrier)
    (hg : ∀ β ∈ γ, β ∈ D.T → B.Good β)
    (ih : ∀ m, ∀ p ∈ fsDomain N.carrier γ, ∃ q ∈ fsDomain N.carrier γ,
      (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q)
    (hp : p ∈ fsDomain N.carrier γ) {a : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier)
    (hk : IsStem k (D.st γ a)) (m : ℕ) :
    ∃ q ∈ fsDomain N.carrier γ, (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧
      ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q ∧ ∃ G, IsStem n G ∧ Cut G k ∧
        ∀ K, IsGeneric (B.poset (B.index_lt hγ)) K → q ∈ K → Act D K γ a →
          D.pr γ a ⊆ L ∧
            ∀ ζ ν, ZFSet.pair ζ ν ∈ D.pr γ a → Follows k G (tow D K ζ) (ev K ν) := by
  have hi := B.index_lt hγ
  obtain ⟨hE, hEl⟩ := ok.prom γ hγ a ha
  set E := D.pr γ a with hEdef
  by_cases h : E = ∅ ∨ ¬ ∃ K, IsGeneric (B.poset hi) K ∧ p ∈ K ∧ Act D K γ a
  · obtain ⟨q, hq, hqp, hd, n, hn, L, hL⟩ := ih (max m k) p hp
    refine ⟨q, hq, hqp, hd, n, by omega, L, hL, _, isStem_id n, cut_id (by omega),
      fun K hK hqK hact ↦ ?_⟩
    rcases h with h | h
    · rw [h]
      exact ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim,
        fun ζ ν hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
    · exact (h ⟨K, hK, hK.upward hqK hp hqp, hact⟩).elim
  obtain ⟨hne, K, hK, hpK, k', hk', hc⟩ := not_or.mp h |>.imp id not_not.mp
  obtain rfl := hk'.unique hk
  obtain ⟨β, hβ, hβT, hkeep⟩ := hc.resolve_left hne
  obtain ⟨u, huK, hu⟩ := exists_forces_keeps ok hi hK (trans (B.index_mem hi) hβ)
    (trans ok.X_mem hE) hkeep
  obtain ⟨p₁, hp₁, hp₁p, hp₁u⟩ := hK.directed hpK huK
  have hEγ {ζ ν : ZFSet.{u}} (hx : ZFSet.pair ζ ν ∈ E) : ζ ∈ γ := (pair_mem_low.mp (hEl ▸ hx)).2
  obtain ⟨p₂, hp₂, hp₂₁, hd₂, hS⟩ := exists_larger (S := insert β {ζ | ζ ∈ dom E}) ht hi
    (hK.subset hp₁) ((finite_dom (ok.finite E hE)).insert β) (by
      rintro ζ (rfl | hζ)
      · exact hβ
      · obtain ⟨ν, hx⟩ := mem_dom.mp hζ
        exact hEγ hx)
  obtain ⟨q₀, hq₀, hq₀p, hd₀, n, hn, L, hL⟩ := ih (max m k') p₂ hp₂
  obtain ⟨-, hf₀, hs₀, ha₀⟩ := cond_spec hi hq₀
  obtain ⟨q, hq, hd, hqn, hst, hfr⟩ := exists_normal (S := {x | x ∈ dom q₀}) (n := n) (L := L ∪ E)
    ok hi hf₀ (fun _ h ↦ hs₀ h) hL.prev (fun ζ ↦ D.st ζ (apply q₀ ζ)) hL.stem
    (fun ζ ↦ apply q₀ ζ) (fun ζ hζ _ ↦ (ha₀ ζ hζ).1) (ok.union L hL.mem E hE)
    fun ζ ν hx ↦ (ZFSet.mem_union.mp hx).elim (hL.level ζ ν)
      fun h ↦ hd₀ (hS ζ (.inr (mem_dom.mpr ⟨ν, h⟩)))
  have hdq : dom q₀ ⊆ dom q := fun x hx ↦ (hd x).mpr hx
  have hle := (below_of_same ok ht hi (fun x hx y hy ↦ hg y (B.subset_of_mem hi hx hy)) hq
    hqn hL hdq (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) hst
      hfr).le ht hi hq hq₀
  have hle₁ := (B.poset hi).le_trans ((B.poset hi).le_trans hle hq₀p) hp₂₁
  have hβq : β ∈ dom q := hdq (hd₀ (hS β (.inl rfl)))
  have hk₂ (K' : Set ZFSet.{u}) (hK' : IsGeneric (B.poset hi) K') (hqK : q ∈ K') :
      Keeps D K' β E k' := hu K' hK' (hK'.upward hqK (hK.subset huK)
    ((B.poset hi).le_trans hle₁ hp₁u))
  refine ⟨q, hq, (B.poset hi).le_trans hle₁ hp₁p, fun x hx ↦ ?_, n, by omega, L ∪ E, hqn,
    D.st β (apply q β), hqn.stem β hβq hβT, ?_, fun K' hK' hqK _ ↦
      ⟨fun x hx ↦ ZFSet.mem_union.mpr (.inr hx), fun ζ ν hx ↦ ?_⟩⟩
  · exact hdq (hd₀ (hd₂ (dom_of_le hi hp₁p hx)))
  · obtain ⟨K', hK', hqK⟩ := exists_generic N (B.poset hi) hq
    exact (hqn.stem β hβq hβT).cut_of_sub (inj_tow ok ht hi hg hK' hβ hβT) (hqn.sub_tow hqK hβq)
      (by omega) (hk₂ K' hK' hqK).1
  · exact ((hk₂ K' hK' hqK).2 ζ ν hx).mono (hqn.sub_tow hqK hβq)

/-- Below a condition with one more coordinate there is a normal condition. The iteration need not
use the forcing of the last coordinate. -/
private theorem top_tower (ok : D.Ok N.carrier) (ht : IsTower D B) (hγ : γ ∈ aleph2In N.carrier)
    (hT : γ ∈ D.T) (hg : ∀ β ∈ γ, β ∈ D.T → B.Good β)
    (ih : ∀ m, ∀ p ∈ fsDomain N.carrier γ, ∃ q ∈ fsDomain N.carrier γ,
      (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q)
    (hp : p ∈ fsDomain N.carrier γ) {a : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier) (m : ℕ) :
    ∃ q ∈ fsDomain N.carrier γ, (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧
      ∃ b ∈ aleph1In N.carrier, (∀ K, IsGeneric (B.poset (B.index_lt hγ)) K → q ∈ K →
        Rel D K γ b a) ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L (insert (ZFSet.pair γ b) q) := by
  have hi := B.index_lt hγ
  obtain ⟨k, hk⟩ := ok.stem γ hγ _ ha
  obtain ⟨q, hq, hqp, hdq, n, hn, L, hL, G, hG, hc, hkey⟩ := step ok ht hγ hg ih hp ha hk m
  have hLγ : low L γ = L := hL.low_eq hi ok hq
  obtain ⟨b, hb, hbs, hbp⟩ := ok.surj γ hγ n _ (hk.glue hG hc) L hL.mem hLγ
  refine ⟨q, hq, hqp, hdq, b, hb, fun K hK hqK hact ↦ ?_, n, hn, L, ?_⟩
  · obtain ⟨h1, h2⟩ := hkey K hK hqK hact
    have hcoh := NormalAt.coh ok ht hi hg hK hL hqK (B.index_ordinal hi)
    refine ⟨⟨k, hk, fun i j h ↦ hbs ▸ .inl h, hbp ▸ h1, fun ζ ν hx ↦ ?_⟩,
      .inl ⟨n, hbs ▸ hk.glue hG hc, by rwa [hbp, ← hLγ]⟩⟩
    rw [hbs]
    exact (h2 ζ ν hx).glue hk hc
  have hqf := (cond_spec hi hq).1
  have hγq : γ ∉ dom q := fun h ↦ ZFSet.mem_irrefl _ ((cond_spec hi hq).2.2.1 h)
  have hqf' := isFunction_insert_pair (b := b) hqf hγq
  have hab : apply (insert (ZFSet.pair γ b) q) γ = b :=
    apply_eq_of_mem hqf' (ZFSet.mem_insert _ _)
  have haq {x : ZFSet.{u}} (hx : x ∈ dom q) : apply (insert (ZFSet.pair γ b) q) x = apply q x :=
    apply_eq_of_mem hqf' (ZFSet.mem_insert_of_mem _ (pair_apply_mem hqf hx))
  refine ⟨hL.mem, fun ζ ν hx ↦ ?_, fun x hx hxT ↦ ?_, fun x hx hxT ↦ ?_, fun x hx hxT hx0 ↦ ?_⟩
  · rw [dom_insert_pair]
    exact ZFSet.mem_insert_of_mem _ (hL.level ζ ν hx)
  · rw [dom_insert_pair] at hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · rw [hab, hbs]
      exact hk.glue hG hc
    · exact haq hx ▸ hL.stem x hx hxT
  · rw [dom_insert_pair] at hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · rw [hab, hbp, hLγ]
    · exact haq hx ▸ hL.prom x hx hxT
  · rw [dom_insert_pair] at hx ⊢
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact (hxT hT).elim
    · obtain ⟨θ, hθ, h⟩ := hL.prev x hx hxT hx0
      exact ⟨θ, ZFSet.mem_insert_of_mem _ hθ, h⟩

/-- Below a condition with one more coordinate there is a normal condition. -/
private theorem top (ok : D.Ok N.carrier) (ht : IsTower D B) (hγ : γ ∈ aleph2In N.carrier)
    (hg : ∀ β ∈ γ, β ∈ D.T → B.Good β)
    (ih : ∀ m, ∀ p ∈ fsDomain N.carrier γ, ∃ q ∈ fsDomain N.carrier γ,
      (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q)
    (hp : p ∈ fsDomain N.carrier γ) {a : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier) (m : ℕ) :
    ∃ q ∈ fsDomain N.carrier γ, (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧
      ∃ b ∈ aleph1In N.carrier, (∀ K, IsGeneric (B.poset (B.index_lt hγ)) K → q ∈ K →
        Rel' D B hγ K b a) ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L (insert (ZFSet.pair γ b) q) := by
  by_cases hT : γ ∈ D.T
  · obtain ⟨q, hq, hqp, hd, b, hb, h, h'⟩ := top_tower ok ht hγ hT hg ih hp ha m
    exact ⟨q, hq, hqp, hd, b, hb, fun K hK hqK ↦ ⟨fun _ ↦ h K hK hqK, fun h ↦ (h hT).elim⟩, h'⟩
  have hi := B.index_lt hγ
  -- At a free stage zero no earlier coordinate is needed.
  have hs : {θ | D.Prev γ θ}.Subsingleton := fun _ h _ h' ↦ Code.Prev.unique h h'
  obtain ⟨p', hp', hpp, hd', hS⟩ := exists_larger ht hi hp hs.finite fun _ h ↦ h.2.1
  obtain ⟨q, hq, hqp, hdq, n, hn, L, hL⟩ := ih m p' hp'
  refine ⟨q, hq, (B.poset hi).le_trans hqp hpp, fun _ h ↦ hdq (hd' h), a, ha,
    fun K hK _ ↦ Rel'.refl hK ha, n, hn, L, ?_⟩
  have hqf := (cond_spec hi hq).1
  have hγq : γ ∉ dom q := fun h ↦ ZFSet.mem_irrefl _ ((cond_spec hi hq).2.2.1 h)
  have hqf' := isFunction_insert_pair (b := a) hqf hγq
  have haq {x : ZFSet.{u}} (hx : x ∈ dom q) : apply (insert (ZFSet.pair γ a) q) x = apply q x :=
    apply_eq_of_mem hqf' (ZFSet.mem_insert_of_mem _ (pair_apply_mem hqf hx))
  have hdom {x : ZFSet.{u}} (hx : x ∈ dom (insert (ZFSet.pair γ a) q)) (hxT : x ∈ D.T) :
      x ∈ dom q := by
    rw [dom_insert_pair] at hx
    exact (ZFSet.mem_insert_iff.mp hx).resolve_left fun h ↦ hT (h ▸ hxT)
  refine ⟨hL.mem, fun ζ ν hx ↦ ?_, fun x hx hxT ↦ ?_, fun x hx hxT ↦ ?_, fun x hx hxT hx0 ↦ ?_⟩
  · rw [dom_insert_pair]
    exact ZFSet.mem_insert_of_mem _ (hL.level ζ ν hx)
  · exact haq (hdom hx hxT) ▸ hL.stem x (hdom hx hxT) hxT
  · exact haq (hdom hx hxT) ▸ hL.prom x (hdom hx hxT) hxT
  · rw [dom_insert_pair] at hx ⊢
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · obtain ⟨θ, hθ⟩ := ok.prev _ hγ hT hx0
      exact ⟨θ, ZFSet.mem_insert_of_mem _ (hdq (hS θ hθ)), hθ⟩
    · obtain ⟨θ, hθ, h⟩ := hL.prev x hx hxT hx0
      exact ⟨θ, ZFSet.mem_insert_of_mem _ hθ, h⟩

/-- The normal conditions of large height are dense. -/
theorem exists_normal_le (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hg : ∀ γ ∈ α, γ ∈ D.T → B.Good γ) (m : ℕ) (hp : p ∈ fsDomain N.carrier α) :
    ∃ q ∈ fsDomain N.carrier α, (B.poset hα).Le q p ∧ dom p ⊆ dom q ∧
      ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q := by
  induction α using ZFSet.inductionOn generalizing m p with
  | _ α ih =>
  obtain ⟨hpF, hpf, hps, hpa⟩ := cond_spec hα hp
  by_cases h0 : dom p = ∅
  · have hn (x : ZFSet.{u}) : x ∉ dom p := h0 ▸ ZFSet.notMem_empty x
    exact ⟨p, hp, (B.poset hα).le_refl p hp, fun _ h ↦ h, m, le_rfl, ∅, ok.empty,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim, fun γ h ↦ (hn γ h).elim,
      fun γ h ↦ (hn γ h).elim, fun γ h ↦ (hn γ h).elim⟩
  obtain ⟨x, hx⟩ := (ZFSet.eq_empty_or_nonempty _).resolve_left h0
  obtain ⟨γ, hγp, hmax⟩ := exists_max hpf ⟨x, hx⟩ fun y hy ↦ (B.index_ordinal hα).mem (hps hy)
  have hγα := hps hγp
  have hγ := B.index_subset hα hγα
  have hi := B.index_lt hγ
  have hsub := B.subset_of_mem hα hγα
  have hg' : ∀ β ∈ γ, β ∈ D.T → B.Good β := fun β hβ ↦ hg β (hsub hβ)
  obtain ⟨ha, -⟩ := hpa γ hγp
  obtain ⟨q, hq, hqp, hdq, b, hb, hrel, h⟩ := top ok ht hγ hg'
    (fun m p hp ↦ ih γ hγα hi hg' m hp) (Book.restrict_mem_domain hα hi hsub hp) ha m
  have hii := B.index_succ hγ
  have hsub' : insert γ γ ⊆ α := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
    (fun h ↦ h ▸ hγα) fun h ↦ hsub h
  have hpi : p ∈ fsDomain N.carrier (insert γ γ) :=
    (mem_fsDomain_iff_dom_subset (B.index_mem hii) (B.index_mem hα) hsub').mpr
      ⟨hp, fun x hx ↦ ZFSet.mem_insert_iff.mpr (hmax x hx).symm⟩
  have hle : (B.poset hii).Le (insert (ZFSet.pair γ b) q) p := by
    refine Book.insert_le hγ hq hb hpi hqp fun hgood _ ↦ (fsNameMem_iff_forall_generic N B.mem
      B.func hi (Book.name_mem hγ) hq hb ha).mpr fun K hK hqK ↦ ?_
    by_cases hT : γ ∈ D.T
    · exact (ht γ hT hγ K hK _ hb _ ha).mpr ((hrel K hK hqK).1 hT)
    · exact (hrel K hK hqK).2 hT hgood
  have hqi : insert (ZFSet.pair γ b) q ∈ fsDomain N.carrier (insert γ γ) :=
    ((mem_fsIterLe_iff (B.index_subset hii) (B.index_mem hii)).mp hle).1
  exact ⟨_, Book.domain_mono hα hii hsub' hqi,
    (fsIter_le_iff_of_mem hα hii hsub' hqi hpi).mpr hle, dom_of_le hii hle, h⟩

/-- Below a condition with one more coordinate from `D.T` there is a normal condition, also if the
iteration does not use the forcing of the last coordinate. -/
theorem exists_normal_top (ok : D.Ok N.carrier) (ht : IsTower D B)
    (hγ : γ ∈ aleph2In N.carrier) (hT : γ ∈ D.T) (hg : ∀ β ∈ γ, β ∈ D.T → B.Good β)
    (hp : p ∈ fsDomain N.carrier γ) {a : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier) (m : ℕ) :
    ∃ q ∈ fsDomain N.carrier γ, (B.poset (B.index_lt hγ)).Le q p ∧ dom p ⊆ dom q ∧
      ∃ b ∈ aleph1In N.carrier, (∀ K, IsGeneric (B.poset (B.index_lt hγ)) K → q ∈ K →
        Rel D K γ b a) ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L (insert (ZFSet.pair γ b) q) := by
  obtain ⟨q, hq, hqp, hd, b, hb, h, h'⟩ := top ok ht hγ hg
    (fun m _ hp ↦ exists_normal_le ok ht (B.index_lt hγ) hg m hp) hp ha m
  exact ⟨q, hq, hqp, hd, b, hb, fun K hK hqK ↦ (h K hK hqK).1 hT, h'⟩

end TopologyByExample.Forcing.MixedTower
