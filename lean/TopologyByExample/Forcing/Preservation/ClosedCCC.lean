/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countably closed forcing preserves the countable chain condition

A ccc poset `Q` of the ground model remains ccc after forcing with a countably closed poset `P`
(`IsCountablyClosedIn.lift_hasCCC`). Otherwise there are a descending sequence `p α` of length
`ω₁` in `P` and distinct `a α` in `Q` such that `p α` forces `a α` to belong to an antichain.
Then `a α` and `a β` are incompatible for `α < β`, because `p β` forces both of them to belong to
the antichain. This contradicts the ccc of `Q` in the ground model.

In particular countably closed forcing preserves Souslin trees
(`countablyClosed_preserves_souslin_tree`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
The consolidation of countable closure was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Countably closed forcing preserves the countable chain condition of posets of the ground
model. -/
theorem IsCountablyClosedIn.lift_hasCCC {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hP : IsCountablyClosedIn M.carrier P) (hQ : HasCCC M.carrier Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    HasCCC (M.extend P hG).carrier (Q.lift (subset_genericExtension _ hG.one_mem)) := by
  intro A hA ⟨hAs, hAa⟩
  change A ⊆ Q.P at hAs
  by_contra hAc
  have hO := aleph1In_mem (M := M.carrier)
  have hOo := isOrdinal_aleph1In (M := M.carrier)
  have hPM := P.P_mem
  have hQM := Q.P_mem
  have hle := P.le_mem
  have hQl := Q.le_mem
  have hPQ := prod_mem hPM hQM
  have hinj := definable_hasInjectionIn (V := M.carrier)
  obtain ⟨E, hE, hEl, hEA⟩ := exists_decisions M P hG hA hQM
  -- some condition of `G` forces that `A` is an antichain and is not contained in a countable set
  obtain ⟨p₁, hp₁, -, h₁⟩ := hG.exists_decides hG.one_mem (Q := fun q ↦ ∃ a ∈ Q.P, ∃ b ∈ Q.P,
    ¬ a = b ∧ (∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r b ∈ Q.le) ∧
      ZFSet.pair q a ∈ E ∧ ZFSet.pair q b ∈ E) (by zfdef)
  replace h₁ := h₁.resolve_left fun ⟨a, ha, b, hb, hne, hc, h, h'⟩ ↦
    hAa a ((hEA a ha).mpr ⟨_, hp₁, h⟩) b ((hEA b hb).mpr ⟨_, hp₁, h'⟩) hne hc
  obtain ⟨p₀, hp₀, hp₀₁, h₀⟩ := hG.exists_decides hp₁ (Q := fun q ↦
    ∃ C ∈ powersetIn M.carrier Q.P, HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ r ∈ P.P, ZFSet.pair r q ∈ P.le → ∀ a ∈ Q.P, ZFSet.pair r a ∈ E → a ∈ C)
    (by zfdef [hinj])
  replace h₀ := h₀.resolve_left fun ⟨C, hC, hCc, h⟩ ↦ hAc (isCountableIn_of_subset hA
    (subset_genericExtension P hG.one_mem ((mem_powersetIn hQM).mp hC).1) (fun a ha ↦ by
      obtain ⟨p, hp, hpa⟩ := (hEA a (hAs ha)).mp ha
      obtain ⟨r, hr, hrp₀, hrp⟩ := hG.directed hp₀ hp
      exact h r (hG.subset hr) hrp₀ a (hAs ha) (hEl _ _ _ hrp hpa))
    (hCc.mono (subset_genericExtension P hG.one_mem)))
  have hp₀M := M.model.trans hPM (hG.subset hp₀)
  -- the recursion for the conditions `p α` and the members `a α`
  let Step (α f y : ZFSet.{u}) := ∃ p ∈ P.P, ∃ a ∈ Q.P, y = ZFSet.pair p a ∧
    ZFSet.pair p p₀ ∈ P.le ∧ ZFSet.pair p a ∈ E ∧ ∀ β ∈ α, ∀ p' ∈ P.P, ∀ a' ∈ Q.P,
      ZFSet.pair β (ZFSet.pair p' a') ∈ f → ZFSet.pair p p' ∈ P.le ∧ ¬ a = a'
  have hstep {κ f : ZFSet.{u}} (hf : ZFSet.IsFunc κ (ZFSet.prod P.P Q.P) f)
      (h : ∀ β ∈ κ, Step β (restrict f β) (apply f β)) {β p a : ZFSet.{u}}
      (hβ : ZFSet.pair β (ZFSet.pair p a) ∈ f) : P.Le p p₀ ∧ ZFSet.pair p a ∈ E ∧ ∀ γ ∈ β,
        ∀ p' a', ZFSet.pair γ (ZFSet.pair p' a') ∈ f → P.Le p p' ∧ a ≠ a' := by
    obtain ⟨p₂, -, a₂, -, he, h₁, h₂, h₃⟩ := h β (ZFSet.pair_mem_prod.mp (hf.1 hβ)).1
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) hβ] at he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨h₁, h₂, fun γ hγ p' a' h' ↦ ?_⟩
    obtain ⟨hp', ha'⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hf.1 h')).2
    exact h₃ γ hγ p' hp' a' ha' (pair_mem_restrict.mpr ⟨h', hγ⟩)
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step (κ := aleph1In M.carrier) (Step := Step) hO hOo hPQ
    (ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩) (by zfdef) fun α hα f hf hff h ↦ by
      have hαM := M.model.trans hO hα
      have hαc := isCountableIn_of_mem_aleph1In hα
      have hfu := (isFunction_of_isFunc hff).2
      -- the previous conditions form a countable chain
      have hC : ZFSet.sep (fun p ↦ ∃ β ∈ α, ∃ a ∈ Q.P, ZFSet.pair β (ZFSet.pair p a) ∈ f) P.P ∈
        M.carrier := sep_mem_of_definable (by zfdef) hPM
      have hD : ZFSet.sep (fun a ↦ ∃ β ∈ α, ∃ p ∈ P.P, ZFSet.pair β (ZFSet.pair p a) ∈ f) Q.P ∈
        M.carrier := sep_mem_of_definable (by zfdef) hQM
      obtain ⟨q, hq, hqp₀, hqC⟩ := hP.chain_bound (hG.subset hp₀) hC
        (hasInjectionIn_trans hC hαM omega_mem (hasInjectionIn_of_selector hC hαM
          (P := fun p β ↦ ∃ a ∈ Q.P, ZFSet.pair β (ZFSet.pair p a) ∈ f) (by zfdef)
          (fun p hp ↦ (ZFSet.mem_sep.mp hp).2) fun p _ p' _ β _ ⟨a, _, h⟩ ⟨a', _, h'⟩ ↦
            (ZFSet.pair_inj.mp (hfu _ _ _ h h')).1) hαc)
        (fun p hp ↦ by
          obtain ⟨-, β, -, a, -, hβ⟩ := ZFSet.mem_sep.mp hp
          exact (hstep hff h hβ).1)
        fun p hp p' hp' ↦ by
          obtain ⟨hpP, β, hβ, a, -, hβf⟩ := ZFSet.mem_sep.mp hp
          obtain ⟨-, β', hβ', a', -, hβf'⟩ := ZFSet.mem_sep.mp hp'
          rcases ((hOo.mem hα).mem hβ).mem_trichotomous ((hOo.mem hα).mem hβ') with hlt | rfl | hlt
          · exact .inr ((hstep hff h hβf').2.2 _ hlt _ _ hβf).1
          · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (hfu _ _ _ hβf hβf')
            exact .inl (.refl hpP)
          · exact .inl ((hstep hff h hβf).2.2 _ hlt _ _ hβf').1
      -- a condition below them which puts a new element into `A`
      have hDc := hasInjectionIn_trans hD hαM omega_mem (hasInjectionIn_of_selector hD hαM
          (P := fun a β ↦ ∃ p ∈ P.P, ZFSet.pair β (ZFSet.pair p a) ∈ f) (by zfdef)
          (fun a ha ↦ (ZFSet.mem_sep.mp ha).2) fun a _ a' _ β _ ⟨p, _, h⟩ ⟨p', _, h'⟩ ↦
            (ZFSet.pair_inj.mp (hfu _ _ _ h h')).2) hαc
      have hno := h₀ q hq hqp₀
      push Not at hno
      obtain ⟨r, hr, hrq, a, ha, hra, haD⟩ := hno _
        ((mem_powersetIn hQM).mpr ⟨hD, ZFSet.sep_subset⟩) hDc
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, ha⟩, r, hr, a, ha, rfl, P.le_trans hrq hqp₀, hra,
        fun β hβ p' hp' a' ha' hβf ↦ ⟨P.le_trans hrq (hqC p' (ZFSet.mem_sep.mpr
          ⟨hp', β, hβ, a', ha', hβf⟩)), ?_⟩⟩
      rintro rfl
      exact haD (ZFSet.mem_sep.mpr ⟨ha, β, hβ, p', hp', hβf⟩)
  obtain ⟨hf, hff⟩ := (mem_funsIn hO hPQ).mp hf
  -- the members `a α` are pairwise incompatible
  have key {α β p a p' a' : ZFSet.{u}} (hα : ZFSet.pair α (ZFSet.pair p a) ∈ f)
      (hβ : ZFSet.pair β (ZFSet.pair p' a') ∈ f) (h : β ∈ α) : ¬ Q.Compat a a' := fun hc ↦ by
    obtain ⟨hp, hpE, hα'⟩ := hstep hff hfs hα
    obtain ⟨hpp', hne⟩ := hα' β h _ _ hβ
    exact h₁ p hp.mem_left (P.le_trans hp hp₀₁) ⟨a, (Q.le_subset hc.choose_spec.2.1 |>
      ZFSet.pair_mem_prod.mp).2, a', (Q.le_subset hc.choose_spec.2.2 |> ZFSet.pair_mem_prod.mp).2,
      hne, hc, hpE, hEl _ _ _ hpp' (hstep hff hfs hβ).2.1⟩
  obtain ⟨B, hB, hBa, hi⟩ := exists_antichain_hasInjectionIn Q hO
    (R := fun α a ↦ ∃ p ∈ P.P, ZFSet.pair α (ZFSet.pair p a) ∈ f) (by zfdef) (fun α hα ↦ by
      obtain ⟨y, hy, -⟩ := hff.2 α hα
      obtain ⟨p, hp, a, ha, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hff.1 hy)).2
      exact ⟨a, ha, p, hp, hy⟩) fun α hα β hβ a _ a' _ ⟨p, _, h⟩ ⟨p', _, h'⟩ hc ↦ by
        rcases (hOo.mem hα).mem_trichotomous (hOo.mem hβ) with hlt | he | hlt
        exacts [(key h' h hlt hc.symm).elim, he, (key h h' hlt hc).elim]
  exact not_isCountableIn_aleph1In (hasInjectionIn_trans hO hB omega_mem hi (hQ B hB hBa))

/-- Countably closed forcing preserves the Souslin trees of the ground model. -/
theorem countablyClosed_preserves_souslin_tree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {T : ZFSet.{u}} (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T :=
  isBinarySouslinTreeIn_of_hasCCC (N := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem)
    (countablyClosed_aleph1In_eq M poset hClosed hG) hTM hT
    (hClosed.lift_hasCCC (souslinTreePoset_hasCCC T hTM hT) hG)

end TopologyByExample.Forcing
