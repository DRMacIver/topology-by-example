/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Thin
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OpenColouring.FiniteCliques
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# The poset of finite cliques

Let `y` be a sequence of reals of length `ω₁` and let an open colouring be given. The conditions of
the clique poset with stem `r` are the finite subsets of `ω₁` which contain `r` and are cliques
along `y`, ordered by reverse inclusion. If `y` avoids the bad slices given by its earlier points
and by a list of all countable sets of finite sequences, the poset with empty stem has the countable
chain condition (`exists_isCliquePoset`). In this case there is a stem such that each condition can
be extended by arbitrarily large points (`IsCliquePoset.exists_unbounded`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureVertices

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The conditions of `Q` are the finite subsets of `O` which contain the stem `r` and are cliques
along `y`, ordered by reverse inclusion. -/
structure IsCliquePoset (O B y r : ZFSet.{u}) (Q : ForcingPoset M) : Prop where
  /-- The conditions are the finite cliques which contain the stem. -/
  mem_iff (F : ZFSet.{u}) : F ∈ Q.P ↔ r ⊆ F ∧ F ⊆ O ∧ {x | x ∈ F}.Finite ∧
    ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b)
  /-- The order is reverse inclusion. -/
  le_iff (F F' : ZFSet.{u}) : Q.Le F F' ↔ F ∈ Q.P ∧ F' ∈ Q.P ∧ F' ⊆ F

/-- **The clique poset is ccc** under eventual avoidance of bad slices. -/
theorem OCAEventuallyAvoids.exists_isCliquePoset {X B y : ZFSet.{u}}
    (havoid : OCAEventuallyAvoids M X B y) (hX : X ∈ M) (hB : B ∈ M) (hy : y ∈ M)
    (hXs : X ⊆ omegaFunsIn M) (hsymm : OCABasisSymm B) (hyi : IsInjection (aleph1In M) X y) :
    ∃ Q : ForcingPoset M, IsCliquePoset (aleph1In M) B y ∅ Q ∧ HasCCC M Q := by
  have hO := aleph1In_mem (M := M)
  let P := ZFSet.sep (fun F ↦ ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b))
    (finSubsetsIn M (aleph1In M))
  have hF := finSubsetsIn_mem hO
  have hP : P ∈ M := sep_mem_of_definable (by
    zfdef [definable_ocaOpenPair hB (.apply (.const hy) (.var _)) (.apply (.const hy) (.var _))]) hF
  have hPm (F : ZFSet.{u}) : F ∈ P ↔ F ⊆ aleph1In M ∧ {x | x ∈ F}.Finite ∧
      ∀ a ∈ F, ∀ b ∈ F, a ≠ b → OCAOpenPair B (apply y a) (apply y b) := by
    refine ZFSet.mem_sep.trans ((and_congr_left' ((mem_finSubsetsIn hO).trans
      ⟨fun h ↦ ⟨h.2.1, IsFiniteIn.finite h.2.2⟩, fun h ↦ ?_⟩)).trans and_assoc)
    obtain ⟨F', hF', hfin, he⟩ := exists_isFiniteIn_of_finite h.2 fun x hx ↦ trans hO (h.1 hx)
    obtain rfl : F' = F := ZFSet.ext he
    exact ⟨hF', h.1, hfin⟩
  have h0 : ∅ ∈ P := (hPm _).mpr ⟨ZFSet.empty_subset _, by simp, fun a ha ↦
    (ZFSet.notMem_empty a ha).elim⟩
  let Q := supersetPoset hP h0 fun p _ ↦ ZFSet.empty_subset p
  have hQ : IsCliquePoset (aleph1In M) B y ∅ Q := by
    constructor
    · rw [supersetPoset_P]
      exact fun F ↦ (hPm F).trans (and_iff_right (ZFSet.empty_subset F)).symm
    · rw [supersetPoset_P]
      exact fun _ _ ↦ supersetPoset_le
  refine ⟨Q, hQ, fun A hA hanti ↦ ?_⟩
  by_contra hu
  have hAm {F} (h : F ∈ A) := ((hQ.mem_iff F).mp (hanti.1 h)).2
  obtain ⟨F, hF, F', hF', hne, h⟩ := havoid.finPoset_hasCCC hX hB hy hA hXs hsymm hyi
    (fun F hF ↦ ⟨(hAm hF).1, isFiniteIn_of_finite (trans hA hF) (hAm hF).2.1⟩)
    (fun F hF ↦ (hAm hF).2.2) hu
  have hFF : F ∪ F' ∈ Q.P := (hQ.mem_iff _).mpr ⟨ZFSet.empty_subset _, fun a ha ↦
    (ZFSet.mem_union.mp ha).elim (fun h ↦ (hAm hF).1 h) fun h ↦ (hAm hF').1 h,
      ((hAm hF).2.1.union (hAm hF').2.1).subset fun _ ha ↦ ZFSet.mem_union.mp ha, h⟩
  exact hanti.2 F hF F' hF' hne ⟨_, hFF,
    (hQ.le_iff _ _).mpr ⟨hFF, hanti.1 hF, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    (hQ.le_iff _ _).mpr ⟨hFF, hanti.1 hF', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- The clique poset is ccc when the avoidance bounds come from a listing. -/
theorem exists_isCliquePoset {X B eW y : ZFSet.{u}} (hX : X ∈ M) (hB : B ∈ M) (hy : y ∈ M)
    (hXs : X ⊆ omegaFunsIn M) (hsymm : OCABasisSymm B) (hyi : IsInjection (aleph1In M) X y)
    (hes : ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply eW δ = W)
    (hya : ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
      ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
      ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
        ¬ ocaBadSlicePred X B (apply eW δ) n k z V (apply y α)) :
    ∃ Q : ForcingPoset M, IsCliquePoset (aleph1In M) B y ∅ Q ∧ HasCCC M Q :=
  (ocaEventuallyAvoids_of_list hes hya).exists_isCliquePoset hX hB hy hXs hsymm hyi

/-- If a clique poset of a larger model is ccc there, then a clique poset of the smaller model with
a larger stem has no uncountable antichains in the larger model. -/
theorem IsCliquePoset.thinIn {N : Set ZFSet.{u}} [TransitiveModel N] {O B y r r' : ZFSet.{u}}
    {Q : ForcingPoset M} {Q' : ForcingPoset N} (hQ : IsCliquePoset O B y r Q)
    (hQ' : IsCliquePoset O B y r' Q') (hr : r' ⊆ r) (h : HasCCC N Q') : ThinIn N Q := by
  have hm {F : ZFSet.{u}} : F ∈ Q.P ↔ F ∈ Q'.P ∧ r ⊆ F := by
    rw [hQ.mem_iff, hQ'.mem_iff]
    exact ⟨fun ⟨h, h'⟩ ↦ ⟨⟨fun _ hx ↦ h (hr hx), h'⟩, h⟩, fun ⟨⟨_, h'⟩, h⟩ ↦ ⟨h, h'⟩⟩
  refine fun A hA hAQ hanti ↦ h A hA ⟨fun F hF ↦ (hm.mp (hAQ hF)).1,
    fun p hp q hq hne ⟨t, ht, h1, h2⟩ ↦ hanti p hp q hq hne ?_⟩
  have h1 := ((hQ'.le_iff _ _).mp h1).2.2
  have h2 := ((hQ'.le_iff _ _).mp h2).2.2
  have htQ : t ∈ Q.P := hm.mpr ⟨ht, fun _ hx ↦ h1 ((hm.mp (hAQ hp)).2 hx)⟩
  exact ⟨t, htQ, (hQ.le_iff _ _).mpr ⟨htQ, hAQ hp, h1⟩, (hQ.le_iff _ _).mpr ⟨htQ, hAQ hq, h2⟩⟩

/-- Let `y` be a sequence of points of `X` and let `idx` be an injection of `X` into `ω₁`. If the
clique poset with empty stem is ccc, then there is a stem such that each condition can be extended
by points with arbitrarily large index. -/
theorem IsCliquePoset.exists_unbounded {X B y idx : ZFSet.{u}} {Q : ForcingPoset M}
    (hQ : IsCliquePoset (aleph1In M) B y ∅ Q) (hccc : HasCCC M Q) (hy : y ∈ M)
    (hyi : IsInjection (aleph1In M) X y) (hi : idx ∈ M) (hii : IsInjection X (aleph1In M) idx) :
    ∃ r, ∃ Q' : ForcingPoset M, IsCliquePoset (aleph1In M) B y r Q' ∧ HasCCC M Q' ∧
      ∀ F ∈ Q'.P, ∀ γ ∈ aleph1In M, ∃ F' ∈ Q'.P, F ⊆ F' ∧ ∃ δ ∈ F', γ ∈ apply idx (apply y δ) := by
  have hO := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hP := Q.P_mem
  have hyX {β} (hβ : β ∈ aleph1In M) : apply y β ∈ X := apply_mem_codomain hyi.1 hβ
  have hjO {β} (hβ : β ∈ aleph1In M) : apply idx (apply y β) ∈ aleph1In M :=
    apply_mem_codomain hii.1 (hyX hβ)
  -- the conditions which bound the clique, and a maximal antichain of them
  let Bd (F γ : ZFSet.{u}) : Prop := ∀ F' ∈ Q.P, F ⊆ F' → ∀ δ ∈ F', γ ∉ apply idx (apply y δ)
  have hBd : Definable2 M Bd := by
    unfold Bd
    zfdef
  let S := ZFSet.sep (fun F ↦ ∃ γ ∈ aleph1In M, Bd F γ) Q.P
  have hS : S ∈ M := sep_mem_of_definable (by zfdef [hBd]) hP
  obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
  obtain ⟨hAM, hanti⟩ := (mem_antichainsIn Q).mp hA
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hAM hO hBd fun F hF ↦
    (ZFSet.mem_sep.mp (hAS hF)).2
  have hgO : ran g ⊆ aleph1In M := fun y hy ↦
    let ⟨_, h⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  obtain ⟨γ, hγ, hγg⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hg) hgO
    (isCountableIn_of_hasInjectionIn (ran_mem hg) hAM (hasInjectionIn_ran_of_func hAM hg hgf)
      (hccc A hAM hanti))
  -- a point whose index is larger than the bounds
  obtain ⟨β, hβ, hγβ⟩ : ∃ β ∈ aleph1In M, γ ∈ apply idx (apply y β) := by
    by_contra! hno
    have hγM := trans hO hγ
    refine not_isCountableIn_aleph1In (SouslinPair.countable_of_relation hO (insert_mem hγM hγM)
      (isCountableIn_insert hγM hγM (isCountableIn_of_mem_aleph1In hγ))
      (R := fun β a ↦ a = apply idx (apply y β)) (by zfdef)
        (fun β hβ ↦ ⟨_, ?_, rfl⟩) fun β hβ β' hβ' a _ h h' ↦
          hyi.apply_inj hβ hβ' (hii.apply_inj (hyX hβ) (hyX hβ') (h.symm.trans h')))
    rcases (ho.mem (hjO hβ)).mem_trichotomous (ho.mem hγ) with h | h | h
    exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hno β hβ h).elim]
  have hβQ : {β} ∈ Q.P := (hQ.mem_iff _).mpr ⟨ZFSet.empty_subset _,
    fun a ha ↦ ZFSet.mem_singleton.mp ha ▸ hβ, by simp, fun a ha b hb hab ↦
      (hab ((ZFSet.mem_singleton.mp ha).trans (ZFSet.mem_singleton.mp hb).symm)).elim⟩
  have hβM := trans hP hβQ
  have hP' : ZFSet.sep (fun F ↦ {β} ⊆ F) Q.P ∈ M := sep_mem_of_definable (by zfdef) hP
  let Q' := supersetPoset hP' (ZFSet.mem_sep.mpr ⟨hβQ, subset_rfl⟩)
    fun p hp ↦ (ZFSet.mem_sep.mp hp).2
  have hQ' : IsCliquePoset (aleph1In M) B y {β} Q' := by
    constructor
    · rw [supersetPoset_P]
      exact fun F ↦ ZFSet.mem_sep.trans ((and_congr_left' ((hQ.mem_iff F).trans
        (and_iff_right (ZFSet.empty_subset F)))).trans and_comm)
    · rw [supersetPoset_P]
      exact fun _ _ ↦ supersetPoset_le
  have hthin := hQ'.thinIn hQ (ZFSet.empty_subset _) hccc
  refine ⟨_, Q', hQ', fun A hA h ↦ hthin A hA h.1 h.2, fun F hF γ' hγ' ↦ ?_⟩
  obtain ⟨hβF, hF⟩ := (hQ'.mem_iff F).mp hF
  replace hF := (hQ.mem_iff F).mpr ⟨ZFSet.empty_subset F, hF⟩
  by_contra! hno
  replace hno : Bd F γ' := fun F' hF' h ↦ hno F' ((hQ'.mem_iff F').mpr
    ⟨fun _ hx ↦ h (hβF hx), ((hQ.mem_iff F').mp hF').2⟩) h
  obtain ⟨F₀, hF₀, F', hF', h1, h2⟩ := hAm F (ZFSet.mem_sep.mpr ⟨hF, γ', hγ', hno⟩)
  have hg₀ := hγg _ (mem_ran.mpr ⟨F₀, pair_apply_mem_of_isFunc hgf hF₀⟩)
  exact hgs F₀ hF₀ F' hF' ((hQ.le_iff _ _).mp h2).2.2 β
    (((hQ.le_iff _ _).mp h1).2.2 (hβF (ZFSet.mem_singleton.mpr rfl)))
    ((ho.mem (hjO hβ)).isTransitive.mem_trans hg₀ hγβ)

end TopologyByExample.Forcing
