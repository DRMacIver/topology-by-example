/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.FilterMiller.Reals
import TopologyByExample.Forcing.Definability.Tail
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Precaliber.Diagonal

/-!
# A coherent sequence of injections

Every transitive model of ZFC contains injections `e α : α → ω`, for `α < ω₁`, such that `e α` and
`e γ` differ at only finitely many elements of `γ` when `γ < α` (`exists_coherent_injections`).

Let `ev α : α → ω` be any injections. Put `f α ξ = max (ev α β) (f β ξ)`, where `β` is the element
of `α` above `ξ` with the least number `ev α β`, and `f α ξ = 0` if no element of `α` is above `ξ`.
By induction on `α` the functions `f α` are finite-to-one and coherent. The finitely many elements
of a fibre are then distinguished by finite parts of different sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FilterMiller CccPrecaliber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The recursive rule: `f α ξ` is the greater one of `ev α β` and `f β ξ` for the element `β` of
`α` above `ξ` with the least number `ev α β`. -/
private def Next (ev f : ZFSet.{u} → ZFSet.{u} → ℕ) (α ξ : ZFSet.{u}) : Prop :=
  ((∀ β ∈ α, ξ ∉ β) ∧ f α ξ = 0) ∨ ∃ β ∈ α, ξ ∈ β ∧ (∀ β' ∈ α, ξ ∈ β' → ev α β ≤ ev α β') ∧
    f α ξ = max (ev α β) (f β ξ)

/-- A function with the recursive rule belongs to the model. -/
private theorem exists_next {ev : ZFSet.{u} → ZFSet.{u} → ℕ}
    (hev : Definable3 M (fun n x y ↦ de ℕ n = ev x y))
    (hevi : ∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ α' ∈ β, ev β α = ev β α' → α = α') :
    ∃ f : ZFSet.{u} → ZFSet.{u} → ℕ, Definable3 M (fun n x y ↦ de ℕ n = f x y) ∧
      ∀ α ∈ aleph1In M, ∀ ξ ∈ α, Next ev f α ξ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO := isOrdinal_aleph1In (M := M)
  have hPM := prod_mem h1 (omega_mem (M := M))
  have hA := powersetIn_mem hPM
  let g (b ξ : ZFSet.{u}) : ℕ := sInf {n | ZFSet.pair ξ (en n) ∈ b}
  have hen : DefTerm M (fun ρ ↦ en (de ℕ (ρ 0))) := .en (.ofDef (.var 0))
  have hg : Definable3 M (fun n x y ↦ de ℕ n = g x y) := by
    have h : FilterMiller.Term M (fun ρ ↦ sInf {n | ZFSet.pair (ρ 1) (en n) ∈ ρ 0}) :=
      term_sInf (by tvdef [hen])
    exact h
  let W (α r ξ : ZFSet.{u}) (v : ℕ) : Prop := ∃ β ∈ α, ξ ∈ β ∧
    (∀ β' ∈ α, ξ ∈ β' → ev α β ≤ ev α β') ∧ ∃ b ∈ powersetIn M
      (ZFSet.prod (aleph1In M) ZFSet.omega), ZFSet.pair β b ∈ r ∧ ev α β ≤ v ∧ g b ξ ≤ v ∧
        (v = ev α β ∨ v = g b ξ)
  have hW : FilterMiller.Term M (fun ρ ↦ sInf {v | W (ρ 0) (ρ 1) (ρ 2) v}) :=
    term_sInf (by unfold W; tvdef [natFun₂ hev, natFun₂ hg])
  let Step (α r y : ZFSet.{u}) : Prop := ∀ ξ ∈ α, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
    ZFSet.pair ξ n ∈ y ↔ de ℕ n = sInf {v | W α r ξ v}
  have hStep : Definable3 M Step := by
    have h : DefinablePred M (fun ρ ↦ de ℕ (ρ 0) = sInf {v | W (ρ 2) (ρ 3) (ρ 1) v}) :=
      (hW.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
    unfold Step
    tvdef [h]
  obtain ⟨F, hF, hFs⟩ := exists_ord_seq_of_step h1 hO hA
    ((mem_powersetIn hPM).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩) hStep fun α hα r hr _ _ ↦ by
      have hαM := trans h1 hα
      refine ⟨ZFSet.pairSep (fun ξ n ↦ de ℕ n = sInf {v | W α r ξ v}) α ZFSet.omega,
        (mem_powersetIn hPM).mpr ⟨?_, fun z hz ↦ ?_⟩, fun ξ hξ n hn ↦ ?_⟩
      · have h := DefinablePred.spec_tail (hW.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)) 2
          (ν := fun i ↦ if i = 0 then α else r) (fun i ↦ by split_ifs <;> assumption)
        exact pairSep_mem (h.of_iff fun ρ _ ↦ by simp) hαM omega_mem
      · obtain ⟨ξ, hξ, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hO.isTransitive _ hα hξ, hn⟩
      · refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨ξ, hξ, n, hn, rfl, h⟩⟩
        obtain ⟨ξ', -, n', -, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
  obtain ⟨hFM, hFf⟩ := (mem_funsIn h1 hA).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hFp {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) : ZFSet.pair β (apply F β) ∈ F :=
    pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hβ)
  let f (x ξ : ZFSet.{u}) : ℕ := sInf {n | ∃ b ∈ powersetIn M (ZFSet.prod (aleph1In M) ZFSet.omega),
    ZFSet.pair x b ∈ F ∧ ZFSet.pair ξ (en n) ∈ b}
  have hfg {x : ZFSet.{u}} (hx : x ∈ aleph1In M) (ξ : ZFSet.{u}) : f x ξ = g (apply F x) ξ := by
    refine congrArg sInf (Set.ext fun n ↦ ⟨fun ⟨b, _, h, h'⟩ ↦ ?_, fun h ↦
      ⟨_, apply_mem_codomain hFf hx, hFp hx, h⟩⟩)
    exact (apply_eq_of_mem hFn h).symm ▸ h'
  refine ⟨f, ?_, fun α hα ξ hξ ↦ ?_⟩
  · have h : FilterMiller.Term M (fun ρ ↦ sInf {n | ∃ b ∈ powersetIn M
        (ZFSet.prod (aleph1In M) ZFSet.omega), ZFSet.pair (ρ 0) b ∈ F ∧
          ZFSet.pair (ρ 1) (en n) ∈ b}) := term_sInf (by
      have hen : DefTerm M (fun ρ ↦ en (de ℕ (ρ 1))) := .en (.ofDef (.var 1))
      tvdef [hen])
    exact h
  · have hv : f α ξ = sInf {v | W α (restrict F α) ξ v} := by
      have h := fun n : ℕ ↦ hFs α hα ξ hξ (en n) (en_mem_omega n)
      simp only [de_en] at h
      rw [hfg hα]
      have : {n | ZFSet.pair ξ (en n) ∈ apply F α} = {sInf {v | W α (restrict F α) ξ v}} :=
        Set.ext fun n ↦ h n
      change sInf {n | ZFSet.pair ξ (en n) ∈ apply F α} = _
      rw [this, csInf_singleton]
    by_cases hb : ∃ β ∈ α, ξ ∈ β
    · right
      let S : Set ℕ := {n | ∃ β ∈ α, ξ ∈ β ∧ ev α β = n}
      obtain ⟨β, hβ, hξβ, he⟩ : sInf S ∈ S := Nat.sInf_mem (by
        obtain ⟨β, hβ, h⟩ := hb
        exact ⟨_, β, hβ, h, rfl⟩)
      have hmin : ∀ β' ∈ α, ξ ∈ β' → ev α β ≤ ev α β' := fun β' h h' ↦
        he ▸ Nat.sInf_le ⟨β', h, h', rfl⟩
      have hβ1 := hO.isTransitive _ hα hβ
      refine ⟨β, hβ, hξβ, hmin, ?_⟩
      have : {v | W α (restrict F α) ξ v} = {max (ev α β) (f β ξ)} := by
        ext v
        refine ⟨fun ⟨β', h1, h2, h3, b, _, h4, h5, h6, h7⟩ ↦ ?_, fun h ↦ ?_⟩
        · obtain rfl := hevi α hα β' h1 β hβ (le_antisymm (h3 β hβ hξβ) (hmin β' h1 h2))
          obtain rfl := apply_eq_of_mem hFn (mem_restrict.mp h4).1
          rw [← hfg hβ1] at h6 h7
          rw [Set.mem_singleton_iff]
          omega
        · refine ⟨β, hβ, hξβ, hmin, _, apply_mem_codomain hFf hβ1,
            mem_restrict.mpr ⟨hFp hβ1, _, hβ, _, rfl⟩, ?_⟩
          rw [← hfg hβ1]
          rw [Set.mem_singleton_iff] at h
          omega
      rw [hv, this, csInf_singleton]
    · push Not at hb
      refine .inl ⟨hb, ?_⟩
      rw [hv, Nat.sInf_eq_zero]
      exact .inr (Set.eq_empty_of_forall_notMem fun v ⟨β, h1, h2, _⟩ ↦ hb β h1 h2)

section Combinatorics

variable {ev f : ZFSet.{u} → ZFSet.{u} → ℕ}

private theorem finite_small (hevi : ∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ α' ∈ β, ev β α = ev β α' → α = α')
    {α : ZFSet.{u}} (hα : α ∈ aleph1In M) (k : ℕ) : {β | β ∈ α ∧ ev α β ≤ k}.Finite :=
  Set.Finite.of_injOn (f := ev α) (t := Set.Iic k) (fun _ h ↦ h.2)
    (fun _ h _ h' he ↦ hevi α hα _ h.1 _ h'.1 he) (Set.finite_Iic k)

/-- The functions given by the recursive rule are finite-to-one. -/
private theorem finite_fibre
    (hevi : ∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ α' ∈ β, ev β α = ev β α' → α = α')
    (hf : ∀ α ∈ aleph1In M, ∀ ξ ∈ α, Next ev f α ξ) (k : ℕ) (α : ZFSet.{u}) :
    α ∈ aleph1In M → {ξ | ξ ∈ α ∧ f α ξ ≤ k}.Finite := by
  have hO := isOrdinal_aleph1In (M := M)
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro hα
    have h1 : {ξ | ξ ∈ α ∧ ∀ β ∈ α, ξ ∉ β}.Subsingleton := fun ξ hξ ζ hζ ↦ by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem (hO.isTransitive _ hα hξ.1))
        (hO.mem (hO.isTransitive _ hα hζ.1)) with h | h | h
      exacts [(hξ.2 ζ hζ.1 h).elim, h, (hζ.2 ξ hξ.1 h).elim]
    refine (h1.finite.union ((finite_small hevi hα k).biUnion fun β hβ ↦
      ih β hβ.1 (hO.isTransitive _ hα hβ.1))).subset fun ξ ⟨hξ, hk⟩ ↦ ?_
    rcases hf α hα ξ hξ with ⟨h, -⟩ | ⟨β, hβ, hξβ, -, h⟩
    · exact .inl ⟨hξ, h⟩
    · rw [h, max_le_iff] at hk
      exact .inr (Set.mem_biUnion (show β ∈ {β | β ∈ α ∧ ev α β ≤ k} from ⟨hβ, hk.1⟩)
        ⟨hξβ, hk.2⟩)

/-- The functions given by the recursive rule are coherent. -/
private theorem finite_diff
    (hevi : ∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ α' ∈ β, ev β α = ev β α' → α = α')
    (hf : ∀ α ∈ aleph1In M, ∀ ξ ∈ α, Next ev f α ξ) (α : ZFSet.{u}) :
    α ∈ aleph1In M → ∀ γ ∈ α, {ξ | ξ ∈ γ ∧ f α ξ ≠ f γ ξ}.Finite := by
  have hO := isOrdinal_aleph1In (M := M)
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro hα γ hγ
    have hα' {β : ZFSet.{u}} (h : β ∈ α) := hO.isTransitive _ hα h
    refine ((finite_small hevi hα (ev α γ)).biUnion (t := fun β ↦
      {ξ | ξ ∈ β ∧ f β ξ ≤ ev α γ} ∪ {ξ | ξ ∈ β ∧ ξ ∈ γ ∧ f β ξ ≠ f γ ξ}) fun β hβ ↦
        (finite_fibre hevi hf _ β (hα' hβ.1)).union ?_).subset fun ξ ⟨hξ, hne⟩ ↦ ?_
    · rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem (hα' hβ.1)) (hO.mem (hα' hγ)) with h | rfl | h
      · exact (ih γ hγ (hα' hγ) β h).subset fun ξ hξ ↦ ⟨hξ.1, hξ.2.2.symm⟩
      · exact Set.finite_empty.subset fun ξ hξ ↦ hξ.2.2 rfl
      · exact (ih β hβ.1 (hα' hβ.1) γ h).subset fun ξ hξ ↦ hξ.2
    · rcases hf α hα ξ ((hO.mem hα).isTransitive _ hγ hξ) with ⟨h, -⟩ | ⟨β, hβ, hξβ, hm, h⟩
      · exact (h γ hγ hξ).elim
      · have hle := hm γ hγ hξ
        refine Set.mem_biUnion (show β ∈ {β | β ∈ α ∧ ev α β ≤ ev α γ} from ⟨hβ, hle⟩) ?_
        by_cases hk : f β ξ ≤ ev α γ
        · exact .inl ⟨hξβ, hk⟩
        · refine .inr ⟨hξβ, hξ, fun h' ↦ hne ?_⟩
          rw [h, ← h']
          omega

/-- A length at which `r β` differs from `r ξ` for the elements `ξ` of `β` in the same fibre. -/
private noncomputable def cut (f : ZFSet.{u} → ZFSet.{u} → ℕ) (r : ZFSet.{u} → Set ℕ)
    (α β : ZFSet.{u}) : ℕ :=
  sInf {m | ∀ ξ ∈ β, f α ξ = f α β → ¬ ∀ i < m, i ∈ r ξ ↔ i ∈ r β}

/-- A code of the part of `r β` below `m`. -/
private noncomputable def part (r : ZFSet.{u} → Set ℕ) (m : ℕ) (β : ZFSet.{u}) : ℕ :=
  sInf {c | ∀ i < m, i ∈ fs c ↔ i ∈ r β}

private theorem mem_part (r : ZFSet.{u} → Set ℕ) (m : ℕ) (β : ZFSet.{u}) :
    ∀ i < m, i ∈ fs (part r m β) ↔ i ∈ r β := by
  classical
  refine Nat.sInf_mem (s := {c | ∀ i < m, i ∈ fs c ↔ i ∈ r β})
    ⟨code ((Finset.range m).filter (· ∈ r β)), fun i hi ↦ ?_⟩
  rw [fs_code, Finset.mem_filter, Finset.mem_range, and_iff_right hi]

private theorem cut_spec {r : ZFSet.{u} → Set ℕ} {α β : ZFSet.{u}}
    (hr : ∀ ξ ∈ β, r ξ ≠ r β) (hf : {ξ | ξ ∈ β ∧ f α ξ = f α β}.Finite) :
    ∀ ξ ∈ β, f α ξ = f α β → ¬ ∀ i < cut f r α β, i ∈ r ξ ↔ i ∈ r β := by
  refine Nat.sInf_mem (s := {m | ∀ ξ ∈ β, f α ξ = f α β → ¬ ∀ i < m, i ∈ r ξ ↔ i ∈ r β}) ?_
  have h (ξ : ZFSet.{u}) (hξ : ξ ∈ β) : ∃ i, ¬ (i ∈ r ξ ↔ i ∈ r β) := by
    by_contra! h
    exact hr ξ hξ (Set.ext h)
  choose! d hd using h
  refine ⟨hf.toFinset.sup d + 1, fun ξ hξ he h ↦ hd ξ hξ (h _ (Nat.lt_succ_of_le ?_))⟩
  exact Finset.le_sup (hf.mem_toFinset.mpr ⟨hξ, he⟩)

end Combinatorics

/-- **Coherent injections.** A transitive model of ZFC contains injections `e α : α → ω` for all
`α < ω₁` such that `e α` and `e γ` differ at only finitely many elements of `γ` if `γ < α`. -/
theorem exists_coherent_injections (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ e : ZFSet.{u} → ZFSet.{u} → ℕ, Definable3 M (fun n x y ↦ de ℕ n = e x y) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ) ∧
      ∀ α ∈ aleph1In M, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite := by
  obtain ⟨ev, r, hev, hr, hevi, hri⟩ := exists_coordinates (M := M)
  obtain ⟨f, hfd, hf⟩ := exists_next hev hevi
  have hO := isOrdinal_aleph1In (M := M)
  have hfib := finite_fibre hevi hf
  have hdiff := finite_diff hevi hf
  have hrb {ξ β : ZFSet.{u}} (hβ : β ∈ aleph1In M) (hξ : ξ ∈ β) : r ξ ≠ r β := fun h ↦
    ZFSet.mem_irrefl β (hri ξ (hO.isTransitive _ hβ hξ) β hβ h ▸ hξ)
  have h0 := empty_mem M
  refine ⟨fun α β ↦ Nat.pair (f α β) (Nat.pair (cut f r α β) (part r (cut f r α β) β)), ?_,
    fun α hα β hβ γ hγ he ↦ ?_, fun α hα γ hγ ↦ ?_⟩
  · have h1 : FilterMiller.Term M (fun ρ ↦ cut f r (ρ 0) (ρ 1)) := by
      refine term_sInf (V := fun ρ m ↦ ∀ ξ ∈ ρ 1, f (ρ 0) ξ = f (ρ 0) (ρ 1) →
        ¬ ∀ i, i < m → (i ∈ r ξ ↔ i ∈ r (ρ 1))) ?_
      tvdef [mixed (Q := fun x n ↦ n ∈ r x) hr, natFun₂ hfd]
    have h2 : FilterMiller.Term M (fun ρ ↦ part r (cut f r (ρ 0) (ρ 1)) (ρ 1)) := by
      refine term_sInf (V := fun ρ c ↦ ∀ i, i < cut f r (ρ 0) (ρ 1) → (i ∈ fs c ↔ i ∈ r (ρ 1))) ?_
      tvdef [mixed (Q := fun x n ↦ n ∈ r x) hr, h1]
    exact Term.natPair (natFun₂ hfd (.var 0) (.var 1)) (.natPair h1 h2)
  · have key {β γ : ZFSet.{u}} (hγ : γ ∈ α) (h : β ∈ γ) (he : f α β = f α γ)
        (hc : cut f r α β = cut f r α γ)
        (hp : part r (cut f r α β) β = part r (cut f r α γ) γ) : False := by
      have hγ1 := hO.isTransitive _ hα hγ
      refine cut_spec (f := f) (r := r) (α := α) (fun ξ hξ ↦ hrb hγ1 hξ)
        ((hfib (f α γ) α hα).subset fun ξ hξ ↦ ⟨(hO.mem hα).isTransitive _ hγ hξ.1, hξ.2.le⟩)
        β h he fun i hi ↦ ?_
      rw [← mem_part r _ γ i hi, ← hp, mem_part r _ β i (hc ▸ hi)]
    obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp he
    obtain ⟨h2, h3⟩ := Nat.pair_eq_pair.mp h2
    rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem (hO.isTransitive _ hα hβ))
      (hO.mem (hO.isTransitive _ hα hγ)) with h | h | h
    exacts [(key hγ h h1 h2 h3).elim, h, (key hβ h h1.symm h2.symm h3.symm).elim]
  · have hD := hdiff α hα γ hγ
    have hγ1 := hO.isTransitive _ hα hγ
    let k := hD.toFinset.sup fun ξ ↦ max (f α ξ) (f γ ξ)
    have hk {ξ : ZFSet.{u}} (h : ξ ∈ γ) (h' : f α ξ ≠ f γ ξ) : f α ξ ≤ k ∧ f γ ξ ≤ k :=
      max_le_iff.mp (Finset.le_sup (f := fun ξ ↦ max (f α ξ) (f γ ξ))
        (hD.mem_toFinset.mpr ⟨h, h'⟩))
    refine (hD.union (hfib k γ hγ1)).subset fun β ⟨hβ, hne⟩ ↦ ?_
    by_contra hn
    rw [Set.mem_union, not_or] at hn
    obtain ⟨h1, h2⟩ := hn
    have h1 : f α β = f γ β := by_contra fun h ↦ h1 ⟨hβ, h⟩
    have h2 : k < f γ β := not_le.mp fun h ↦ h2 ⟨hβ, h⟩
    have hc : cut f r α β = cut f r γ β := by
      refine congrArg sInf (Set.ext fun m ↦ forall₂_congr fun ξ hξ ↦ imp_congr_left ?_)
      by_cases h : f α ξ = f γ ξ
      · rw [h, h1]
      · have := hk ((hO.mem hγ1).isTransitive _ hβ hξ) h
        constructor <;> intro h' <;> omega
    exact hne (by dsimp only; rw [h1, hc])

end TopologyByExample.Forcing
