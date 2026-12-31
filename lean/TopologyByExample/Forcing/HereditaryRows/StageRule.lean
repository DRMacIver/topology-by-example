/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.CompanionBook
public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.HereditaryRows.FreeFormula
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Iterations of nice relations and posets of finite free sets

There is a finite support iteration of length `ω₂` in which the relation used at each stage depends
on a listed relation `S` as follows. If `S` is nice, which means that it has a linked colouring or
settles certain relations, then it is used itself. If `S` is a nonempty thin relation, then the
iteration uses the poset of finite free sets. In all other cases it uses a relation with a given
first-order property.

* `StageRule`, `StageRule.Companion`: the rule.
* `StageRule.exists_book`: the iteration. It returns to all names for nice relations.
* `StageRule.good`: the stages are ccc if the relations with the given property are.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FreePoset

/-- The data which determine the relations used by the iteration. -/
structure StageRule where
  /-- The labels for the linked colourings. -/
  data : EscapeData.{u}
  /-- The finite sets of conditions. -/
  finite : ZFSet.{u}
  /-- The questions settled by nice relations. -/
  questions : ZFSet.{u}
  /-- Whether nice relations may settle questions instead of having a linked colouring. -/
  settling : Prop
  /-- The property of the relations which are used by default. -/
  default : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  /-- The parameter in this property. -/
  param : ZFSet.{u}

namespace StageRule

/-- The data belong to the model `N`. -/
structure In (r : StageRule.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  data : r.data.In N
  index : r.data.W = aleph1In N
  finite : r.finite ∈ N
  questions : r.questions ∈ N
  param : r.param ∈ N

/-- The listed relation `S` is nice. -/
@[expose] def IsNice (r : StageRule.{u}) (N : Set ZFSet.{u}) (S : ZFSet.{u}) : Prop :=
  Nice r.data r.finite r.questions r.settling N S

/-- The relation used for the listed relation `S`. -/
@[expose] def Companion (r : StageRule.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (R S : ZFSet.{u}) : Prop :=
  (r.IsNice N S ∧ R = S) ∨
  ((S ≠ ∅ ∧ Thin N S) ∧ ∃ e ∈ N, IsCopy (freeParts N S) (promises N S) R (aleph1In N) e) ∨
  ((¬r.IsNice N S ∧ ¬(S ≠ ∅ ∧ Thin N S)) ∧ r.default N (FSBook.env R (aleph1In N) r.param))

section Code

/-- One set which codes a list of sets. -/
private noncomputable def code : List ZFSet.{u} → ZFSet.{u}
  | [] => ∅
  | a :: l => ZFSet.pair a (code l)

private theorem code_mem {N : Set ZFSet.{u}} [TransitiveModel N] :
    ∀ l : List ZFSet.{u}, (∀ a ∈ l, a ∈ N) → code l ∈ N
  | [], _ => empty_mem N
  | a :: l, h => pair_mem (h a (.head _)) (code_mem l fun b hb ↦ h b (.tail _ hb))

/-- The members of a list, the last one first, before the given sequence. -/
private def push : List ZFSet.{u} → (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}
  | [], ρ => ρ
  | a :: l, ρ => push l (envCons a ρ)

/-- Finitely many parameters of a formula may be replaced by one. -/
private theorem exists_coded (n : ℕ) : ∀ {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop},
    PureFormula Ψ → ∃ Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Θ ∧
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (l : List ZFSet.{u}), l.length = n →
        (∀ a ∈ l, a ∈ N) → ∀ ρ, Θ N (envCons (code l) ρ) ↔ Ψ N (push l ρ) := by
  induction n with
  | zero =>
    refine fun {Ψ} hΨ ↦ ⟨_, hΨ.reindex (· + 1), fun N _ l hl _ ρ ↦ ?_⟩
    obtain rfl := List.length_eq_zero_iff.mp hl
    exact Iff.rfl
  | succ n ih =>
    intro Ψ hΨ
    obtain ⟨Θ, hΘ, h⟩ := ih hΨ
    refine ⟨_, ((PureDelta0.isPair 1 0 2).toPureFormula.and
      (hΘ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3))).ex.ex, fun N _ l hl hlN ρ ↦ ?_⟩
    obtain _ | ⟨a, l⟩ := l
    · exact (Nat.succ_ne_zero n hl.symm).elim
    have hl' : ∀ b ∈ l, b ∈ N := fun b hb ↦ hlN b (.tail _ hb)
    have key : Θ N (envCons (code l) (envCons a ρ)) ↔ Ψ N (push (a :: l) ρ) :=
      h N l (Nat.succ.inj hl) hl' (envCons a ρ)
    have he (a c x : ZFSet.{u}) : (envCons c (envCons a (envCons x ρ)) ∘
        fun | 0 => 0 | 1 => 1 | i + 2 => i + 3 : ℕ → ZFSet.{u}) = envCons c (envCons a ρ) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | _ + 2 => rfl
    constructor
    · rintro ⟨a', -, c, -, hp, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair a (code l) = ZFSet.pair a' c from hp)
      refine key.mp ?_
      rw [← he a (code l) (ZFSet.pair a (code l))]
      exact h'
    · intro h'
      refine ⟨a, hlN a (.head _), code l, code_mem l hl', rfl, ?_⟩
      rw [← key, ← he a (code l) (ZFSet.pair a (code l))] at h'
      exact h'

end Code

/-- The parameters of the rule. -/
private noncomputable def params (r : StageRule.{u}) : List ZFSet.{u} :=
  [r.param, ZFSet.prod r.data.W r.questions, ∅, ZFSet.omega, r.questions, r.finite, r.data.F,
    r.data.Z]

private theorem In.params_mem {r : StageRule.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : r.In N) : ∀ a ∈ r.params, a ∈ N := by
  simp only [params, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨h.param, prod_mem h.data.W h.questions, empty_mem N, omega_mem, h.questions, h.finite,
    h.data.F, h.data.Z⟩

/-- The data belong to every extension with the same first uncountable cardinal. -/
theorem In.mono {r : StageRule.{u}} {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (h : r.In N) (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) : r.In N' :=
  ⟨h.data.mono hN, h.index.trans h1.symm, hN h.finite, hN h.questions, hN h.param⟩

/-- The places of the variables of the formula for nice relations. -/
private def niceVars : ℕ → ℕ
  | 0 => 11
  | 1 => 1
  | 2 => 0
  | 3 => 12
  | 4 => 2
  | 5 => 3
  | 6 => 4
  | 7 => 5
  | 8 => 6
  | 9 => 7
  | 10 => 8
  | _ => 7

/-- The rule is given by a formula, which depends only on the default property and on whether
relations may settle questions. -/
private theorem exists_formula (s : Prop) {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) : ∃ Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Θ ∧
      ∀ (r : StageRule.{u}), r.settling = s → r.default = Φ → ∀ (N : Set ZFSet.{u})
        [TransitiveModel N], r.In N → ∀ R S, S ∈ N →
          (Θ N (Avoid.env R S (aleph1In N) (code r.params)) ↔ r.Companion N R S) := by
  obtain ⟨T, hT, hTs⟩ := exists_niceBy_formula.{u} s 0 1 2 3
  obtain ⟨Φ₁, Ψ₁, hΦ₁, hΨ₁, hF⟩ := FreePoset.exists_property.{u}
  -- the variables are `Z, F, Fn, I, ω, ∅, W × I, p, R, S, W`
  have h1 := (hT.reindex niceVars).ex.ex
  have h2 := (PureDelta0.isEmpty.{u} 9).toPureFormula.not.and
    (hΦ₁.reindex (fun | 0 => 8 | 1 => 9 | 2 => 10 | _ => 4))
  have h3 := hΨ₁.reindex (fun | 0 => 8 | 1 => 9 | 2 => 10 | _ => 4)
  have h4 := hΦ.reindex (fun | 0 => 8 | 1 => 10 | _ => 7)
  obtain ⟨Θ, hΘ, h⟩ := exists_coded 8 ((h1.and (PureDelta0.eq 8 9).toPureFormula).or
    ((h2.and h3).or ((h1.not.and h2.not).and h4)))
  refine ⟨_, hΘ.reindex (fun | 0 => 3 | i + 1 => i), ?_⟩
  rintro ⟨d, Fn, I, s', Φ', p⟩ hs' hΦ' N _ hr R S hS
  obtain rfl : s' = s := hs'
  obtain rfl : Φ' = Φ := hΦ'
  let r : StageRule.{u} := ⟨d, Fn, I, s', Φ', p⟩
  have hc : (Avoid.env R S (aleph1In N) (code r.params) ∘ fun | 0 => 3 | i + 1 => i :
      ℕ → ZFSet.{u}) = envCons (code r.params) (Avoid.env R S (aleph1In N) (code r.params)) := by
    funext i
    cases i <;> rfl
  have key := h N r.params rfl hr.params_mem (Avoid.env R S (aleph1In N) (code r.params))
  rw [← hc] at key
  refine Iff.trans key ?_
  let v := push r.params (Avoid.env R S (aleph1In N) (code r.params))
  obtain ⟨hT₁, hC₁⟩ := hF N (v ∘ fun | 0 => 8 | 1 => 9 | 2 => 10 | _ => 4) hS rfl rfl
  have hn : (∃ c ∈ N, ∃ e ∈ N, T N (envCons e (envCons c v) ∘ niceVars)) ↔
      r.IsNice N S := by
    refine exists_congr fun c ↦ and_congr_right fun _ ↦ exists_congr fun e ↦ and_congr_right
      fun _ ↦ hTs d Fn I N _ fun i ↦ ?_
    match i with
    | 0 => exact hr.index.symm
    | 1 | 2 | 3 | 4 | 5 | 6 | 7 => rfl
    | _ + 8 => rfl
  have hv : (v ∘ fun | 0 => 8 | 1 => 10 | _ => 7 : ℕ → ZFSet.{u}) =
      FSBook.env R (aleph1In N) p := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  have h5 : Φ' N (v ∘ fun | 0 => 8 | 1 => 10 | _ => 7) ↔ Φ' N (FSBook.env R (aleph1In N) p) := by
    rw [hv]
  exact or_congr (and_congr_left' (c := R = S) hn) (or_congr
    (and_congr (and_congr Iff.rfl hT₁ : _ ↔ (S ≠ ∅ ∧ Thin N S)) hC₁)
      (and_congr (and_congr (not_congr hn)
        (not_congr (and_congr Iff.rfl hT₁ : _ ↔ (S ≠ ∅ ∧ Thin N S)))) h5))

namespace Companion

variable {r : StageRule.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] {R S : ZFSet.{u}}

private theorem not_both (hW : r.data.W = aleph1In N) (h : r.IsNice N S) (hT : Thin N S) :
    False := by
  obtain ⟨_, -, _, -, h, -⟩ := h
  exact ZFSet.notMem_empty _ (hT.lt _ _
    (h.refl ∅ (hW ▸ omega_subset_aleph1In ZFSet.omega_zero)))

/-- The companion of a nonempty thin relation is a copy of the poset of finite free sets. -/
theorem exists_isCopy (h : r.Companion N R S) (hW : r.data.W = aleph1In N) (h0 : S ≠ ∅)
    (hS : Thin N S) : ∃ e ∈ N, IsCopy (freeParts N S) (promises N S) R (aleph1In N) e := by
  rcases h with ⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩
  exacts [(not_both hW h hS).elim, h, (h.2 ⟨h0, hS⟩).elim]

/-- The companion of the empty relation has the default property. -/
theorem default_of_empty (h : r.Companion N R ∅) (hW : r.data.W = aleph1In N) :
    r.default N (FSBook.env R (aleph1In N) r.param) := by
  rcases h with ⟨⟨_, -, _, -, h, -⟩, -⟩ | ⟨h, -⟩ | ⟨-, h⟩
  · exact (ZFSet.notMem_empty _
      (h.refl ∅ (hW ▸ omega_subset_aleph1In ZFSet.omega_zero))).elim
  · exact (h.1 rfl).elim
  · exact h

end Companion

variable {M : CTM.{u}} {r : StageRule.{u}} {B : Book M}

/-- The relation used at the stage `α` is the companion of the relation with the name `F`. -/
@[expose] def UsedBy (r : StageRule.{u}) (B : Book M) (F : ZFSet.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    r.Companion (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K)

/-- Each stage of the iteration uses the companion of some relation, and the companion of each
relation is used at arbitrarily late stages. The iteration returns to all names which are forced to
be nice at all late stages. -/
structure Governs (r : StageRule.{u}) (B : Book M) : Prop where
  each : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, r.UsedBy B F hα
  late : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ r.UsedBy B F hα
  returns : B.Returns r.data r.finite r.questions r.settling

/-- **The iteration.** -/
theorem exists_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) (hr : r.In M.carrier)
    (hΦ : PureFormula r.default)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        r.default (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) r.param)) :
    ∃ B : Book M, r.Governs B := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨Θ, hΘ, hspec⟩ := exists_formula r.settling hΦ
  have hsp (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) {S : ZFSet.{u}}
      (hS : S ∈ (M.extend _ hK).carrier) : Θ (M.extend _ hK).carrier
        (Avoid.env R S (aleph1In M.carrier) (code r.params)) ↔
          r.Companion (M.extend _ hK).carrier R S := by
    have h1 := B.aleph1_stage (B.index_lt hα) hK
    rw [← h1]
    exact hspec r rfl rfl (M.extend _ hK).carrier
      (hr.mono (subset_genericExtension _ hK.one_mem) h1) R S hS
  obtain ⟨B, h0, h1, h2⟩ := Book.exists_companions_returning M hGCH hΘ
    (code_mem _ hr.params_mem) fun B α hα K hK S hS hSs ↦ by
      have ha := B.aleph1_stage (B.index_lt hα) hK
      suffices h : ∃ R ∈ (M.extend _ hK).carrier,
          R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
            r.Companion (M.extend _ hK).carrier R S by
        obtain ⟨R, hR, hRs, h⟩ := h
        exact ⟨R, hR, hRs, (hsp B hα hK R hS).mpr h⟩
      by_cases h1 : r.IsNice (M.extend _ hK).carrier S
      · exact ⟨S, hS, hSs, .inl ⟨h1, rfl⟩⟩
      by_cases h2 : S ≠ ∅ ∧ Thin (M.extend _ hK).carrier S
      · obtain ⟨R, hR, hRs, h⟩ := h2.2.exists_isCopy (B.chIn_stage hCH hα hK)
        exact ⟨R, hR, ha ▸ hRs, .inr (.inl ⟨h2, h⟩)⟩
      · obtain ⟨R, hR, hRs, h⟩ := hex B α hα K hK
        exact ⟨R, hR, hRs, .inr (.inr ⟨⟨h1, h2⟩, ha.symm ▸ h⟩)⟩
  have hl (B : Book M) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      B.listed (B.index_lt hα) F K ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  refine ⟨B, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_, fun F hF γ hγ hn ↦ h0 F hF γ hγ
    fun α hα hγα K hK ↦ (hsp B hα hK _ (hl B hα hF hK)).mpr (.inl ⟨hn α hα hγα K hK, rfl⟩)⟩
  · obtain ⟨F, hF, h⟩ := h1 α hα
    exact ⟨F, hF, fun K hK ↦ (hsp B hα hK _ (hl B hα hF hK)).mp (h K hK)⟩
  · obtain ⟨α, hα, hγα, h⟩ := h2 F hF γ hγ
    exact ⟨α, hα, hγα, fun K hK ↦ (hsp B hα hK _ (hl B hα hF hK)).mp (h K hK)⟩

/-- A stage is nice, or it uses a poset of finite free sets, or a relation with the default
property. -/
theorem Governs.cases (h : r.Governs B) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    r.IsNice (M.extend _ hK).carrier (B.rel hα K) ∨
    (∃ S, Thin (M.extend _ hK).carrier S ∧ ∃ e ∈ (M.extend _ hK).carrier,
      IsCopy (freeParts (M.extend _ hK).carrier S) (promises (M.extend _ hK).carrier S)
        (B.rel hα K) (aleph1In (M.extend _ hK).carrier) e) ∨
    r.default (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) r.param) := by
  obtain ⟨F, -, h⟩ := h.each α hα
  rcases h K hK with ⟨h, he⟩ | ⟨h, h'⟩ | ⟨-, h⟩
  · exact .inl (he ▸ h)
  · exact .inr (.inl ⟨_, h.2, h'⟩)
  · exact .inr (.inr (B.aleph1_stage (B.index_lt hα) hK ▸ h))

/-- The default property is used at arbitrarily late stages, for all generic filters. -/
theorem Governs.late_default (h : r.Governs B) (hr : r.In M.carrier) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) : ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        r.default (M.extend _ hK).carrier
          (FSBook.env (B.rel hα K) (aleph1In M.carrier) r.param) := by
  obtain ⟨F, hF, hF0⟩ := Book.exists_listed_empty M
  obtain ⟨α, hα, hγα, h⟩ := h.late F hF γ hγ
  refine ⟨α, hα, hγα, fun K hK ↦ ?_⟩
  have h1 := B.aleph1_stage (B.index_lt hα) hK
  have := (hF0 B α (B.index_lt hα) K ▸ h K hK).default_of_empty (hr.index.trans h1.symm)
  rwa [h1] at this

/-- The relation `R` on `ω₁` is a preorder with countable antichains. -/
structure IsCountablePreorder (N : Set ZFSet.{u}) [TransitiveModel N] (R : ZFSet.{u}) : Prop where
  refl : ∀ ξ ∈ aleph1In N, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ R
  trans : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ∀ ζ ∈ aleph1In N, ZFSet.pair ξ η ∈ R →
    ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  countable : ∀ A ∈ N, A ⊆ aleph1In N → (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η →
    ¬∃ ρ ∈ aleph1In N, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R) → IsCountableIn N A

/-- Each companion order can serve as a default order for a stage rule. -/
theorem IsCountablePreorder.of_companion {N : Set ZFSet.{u}} [TransitiveModel N]
    {I L R S : ZFSet.{u}} (hL : L ∈ N) (h : Forcing.Companion N I L R S) :
    IsCountablePreorder N R := by
  obtain ⟨h1, h2, h3⟩ := h.preorder
  exact ⟨h1, h2, h3, fun _ hA hAW ↦ h.countable_antichain hL hA hAW⟩

/-- The preorders of the class have countable antichains. -/
private theorem isCountablePreorder_of_bounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {R : ZFSet.{u}} (h : BoundedPreorder N (aleph1In N) R) : IsCountablePreorder N R := by
  refine ⟨h.refl, h.top, h.trans, fun A hA hAW hanti ↦ ?_⟩
  obtain ⟨α, hα, hb⟩ := h.bounded A hA fun p hp ↦ ⟨hAW hp, hanti p hp⟩
  have hα' := isLimitOrdinal_aleph1In.2.2 α hα
  refine isCountableIn_of_subset hA (TransitiveModel.trans aleph1In_mem hα') (fun ξ hξ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hα')
  rcases (isOrdinal_aleph1In.mem (hAW hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hα)
    with h | h | h
  exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hb ξ hξ h).elim]

/-- The stages of the iteration are ccc preorders if the relations used by default are. -/
theorem Governs.good (h : r.Governs B) (hr : r.In M.carrier)
    (hd : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      r.default (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) r.param) →
        IsCountablePreorder (M.extend _ hK).carrier (B.rel hα K)) :
    ∀ α ∈ aleph2In M.carrier, B.Good α := by
  intro α hα
  have hp (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      IsCountablePreorder (M.extend _ hK).carrier (B.rel hα K) := by
    have h1 := B.aleph1_stage (B.index_lt hα) hK
    rcases h.cases hα hK with ⟨_, -, _, -, h, -⟩ | ⟨S, hS, e, he, hc⟩ | h
    · rw [hr.index, ← h1] at h
      exact isCountablePreorder_of_bounded h
    · exact ⟨fun _ ↦ hc.refl, fun _ ↦ hc.le_zero, fun _ h1 _ h2 _ h3 ↦ hc.trans h1 h2 h3,
        fun A hA hAW ↦ hc.countable_antichain hS he hA hAW⟩
    · exact hd α hα K hK h
  have hF := Book.name_mem (B := B) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) := by
    refine (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) hF).mpr fun K hK ↦ ?_
    obtain ⟨h1, h2, h3, -⟩ := hp K hK
    rw [B.aleph1_stage (B.index_lt hα) hK] at h1 h2 h3
    refine ⟨h1, h2, fun ξ η ζ h4 h5 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h4
    exact h3 ξ hξ η hη ζ (mem_fsEvalRel.mp h5).2.1 h4 h5
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hα) hF hpre
    (fsIter_hasCCC M B.mem B.func α (B.index_lt hα))).mpr fun K hK A hA hanti ↦ ?_⟩
  have ha := B.aleph1_stage (B.index_lt hα) hK
  exact (hp K hK).countable A hA (ha.symm ▸ hanti.1) fun p hp q hq hpq ⟨r, hr, h⟩ ↦
    hanti.2 p hp q hq hpq ⟨r, by rw [ha] at hr; exact hr, h.1, h.2⟩

end StageRule

end TopologyByExample.Forcing
