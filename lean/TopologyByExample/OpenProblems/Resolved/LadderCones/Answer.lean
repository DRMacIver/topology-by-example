/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Compact
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Consistent
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Tree
public import TopologyByExample.OpenProblems.Resolved.CompactStarEquivalences

/-!
# Completely normal Eberlein compacta from the ladder principle

The ladder principle of `LadderCones.Sentence` gives a system of ladders of
cones on finite-height compact trees. Hence it implies that there is a completely normal Eberlein
compactum with a nonparacompact subspace. The ladder principle is consistent with ZFC by
`LadderCones.Consistent`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.LadderCones

open GruenhageKoszmider (treeLayer level)

/-- The combinatorial content of the ladder principle on types. The relation `R b a β k n` says
that `b` has depth `n` below `a` on the level `(β, k)`. -/
structure Ladders (A B : Type) (R : A → A → B → ℕ → ℕ → Prop) : Prop where
  /-- The level bounds the depth. -/
  lt : ∀ {b a β k n}, R b a β k n → n < k
  /-- Elements of a chain are tips of the level at the same depth. -/
  self : ∀ {b a β k n}, R b a β k n → R b b β k n
  /-- Depth determines the element. -/
  uniq : ∀ {b b' a β k n}, R b a β k n → R b' a β k n → b' = b
  /-- The chain below an element of a chain is an initial segment. -/
  init : ∀ {b a β k n}, R b a β k n → ∀ c m, R c b β k m ↔ R c a β k m ∧ m ≤ n
  /-- A ladder has one level for each bound. -/
  func : ∀ {a β β' k}, (∃ n, R a a β k n) → (∃ n, R a a β' k n) → β' = β
  /-- Ladders are unbounded. -/
  unb : ∀ a l, ∃ β k, l ≤ k ∧ ∃ n, R a a β k n
  /-- Sets of tips have selections of representatives. -/
  sel : ∀ S : Set A, ∃ F : B → ℕ → A → Prop, (∀ β k b b', F β k b → F β k b' → b' = b) ∧
    ∀ a, ∃ l, ∀ β k, l ≤ k → (∃ n, R a a β k n) →
      (a ∈ S → ∃ b ∈ S, F β k b ∧ ∃ n, R b a β k n) ∧ (a ∉ S → ∀ b, ¬ F β k b)
  /-- No choice of levels is finite-to-one. -/
  crowded : ∀ g : A → B × ℕ, (∀ a, ∃ n, R a a (g a).1 (g a).2 n) → ∃ i, {a | g a = i}.Infinite

namespace Ladders

variable {A B : Type} {R : A → A → B → ℕ → ℕ → Prop}

open Classical in
/-- The element of depth `n` below `a`. -/
noncomputable def entry (R : A → A → B → ℕ → ℕ → Prop) (a : A) (i : B × ℕ) (n : ℕ) : Option A :=
  if h : ∃ c, R c a i.1 i.2 n then some h.choose else none

/-- The chain below `a` as a word. -/
noncomputable def word (R : A → A → B → ℕ → ℕ → Prop) (a : A) (i : B × ℕ) : List A :=
  (List.range i.2).filterMap (entry R a i)

theorem word_length (a : A) (i : B × ℕ) : (word R a i).length ≤ i.2 :=
  (List.length_filterMap_le _ _).trans_eq List.length_range

variable (h : Ladders A B R)

include h

theorem entry_eq {c a : A} {i : B × ℕ} {n : ℕ} (hc : R c a i.1 i.2 n) :
    entry R a i n = some c := by
  have hex : ∃ c, R c a i.1 i.2 n := ⟨c, hc⟩
  simp only [entry, hex, ↓reduceDIte]
  exact congrArg some (h.uniq hc hex.choose_spec)

theorem entry_congr {b a : A} {i : B × ℕ} {n : ℕ} (hb : R b a i.1 i.2 n) {m : ℕ} (hm : m ≤ n) :
    entry R b i m = entry R a i m := by
  by_cases hc : ∃ c, R c b i.1 i.2 m
  · obtain ⟨c, hc⟩ := hc
    rw [h.entry_eq hc, h.entry_eq ((h.init hb c m).1 hc).1]
  · have hc' : ¬ ∃ c, R c a i.1 i.2 m := fun ⟨c, hc'⟩ ↦ hc ⟨c, (h.init hb c m).2 ⟨hc', hm⟩⟩
    simp only [entry, hc, hc', ↓reduceDIte]

theorem entry_none {b a : A} {i : B × ℕ} {n : ℕ} (hb : R b a i.1 i.2 n) {m : ℕ} (hm : n < m) :
    entry R b i m = none := by
  have hc : ¬ ∃ c, R c b i.1 i.2 m := fun ⟨c, hc⟩ ↦ ((h.init hb c m).1 hc).2.not_gt hm
  simp only [entry, hc, ↓reduceDIte]

/-- The word of an element of a chain is an initial segment. -/
theorem word_eq {b a : A} {i : B × ℕ} {n : ℕ} (hb : R b a i.1 i.2 n) :
    word R b i = (List.range (n + 1)).filterMap (entry R a i) ∧
      ∃ t, word R a i = word R b i ++ t := by
  have hs : List.range i.2 =
      List.range (n + 1) ++ (List.range (i.2 - (n + 1))).map (n + 1 + ·) := by
    rw [← List.range_add, Nat.add_sub_cancel' (h.lt hb)]
  have h₁ : word R b i = (List.range (n + 1)).filterMap (entry R a i) := by
    rw [word, hs, List.filterMap_append]
    have h₂ : ((List.range (i.2 - (n + 1))).map (n + 1 + ·)).filterMap (entry R b i) = [] := by
      rw [List.filterMap_eq_nil_iff]
      intro m hm
      obtain ⟨j, -, rfl⟩ := List.mem_map.1 hm
      exact h.entry_none hb (by omega)
    rw [h₂, List.append_nil]
    refine List.filterMap_congr rfl ?_
    exact fun m hm ↦ h.entry_congr hb (Nat.le_of_lt_succ (List.mem_range.1 hm))
  refine ⟨h₁, ((List.range (i.2 - (n + 1))).map (n + 1 + ·)).filterMap (entry R a i), ?_⟩
  rw [h₁, word, hs, List.filterMap_append]

theorem word_last {a : A} {i : B × ℕ} (ha : ∃ n, R a a i.1 i.2 n) :
    (word R a i).getLast? = some a := by
  obtain ⟨n, hn⟩ := ha
  rw [(h.word_eq hn).1, List.range_succ, List.filterMap_append]
  simp [h.entry_eq hn]

/-- The ladders on compact trees, with labels given by finite words of tips. -/
theorem exists_system_with_labels : ∃ G : LSys A (B × ℕ), G.Label = List A ∧
    ∀ i x, {w | x ∈ (G.L i).cone w}.Finite := by
  refine ⟨{
    Label := List A
    L := fun i ↦ treeLayer A i.2
    p := Prod.snd
    X := fun a ↦ {i | ∃ n, R a a i.1 i.2 n}
    low := fun a k ↦ ?_
    unbounded := fun a k ↦ ?_
    word := word R
    nonempty := fun a i _ ↦ (level A i.2).inhabited _ (word_length a i)
    inj := fun i a ha b hb hab ↦ ?_
    select := fun S ↦ ?_
    crowded := h.crowded }, rfl, fun i ↦ (level A i.2).finite⟩
  · refine Finite.of_finite_image (f := Prod.snd) ((finite_lt_nat k).subset ?_) ?_
    · rintro _ ⟨i, hi, rfl⟩
      exact hi.2
    · rintro ⟨β, m⟩ hi ⟨β', m'⟩ hi' he
      change m = m' at he
      subst he
      exact congrArg (·, m) (h.func hi'.1 hi.1)
  · obtain ⟨β, m, hm, hn⟩ := h.unb a k
    exact ⟨(β, m), hn, hm⟩
  · have h₁ := h.word_last ha
    have h₂ := h.word_last hb
    change word R a i = word R b i at hab
    rw [hab] at h₁
    exact Option.some.inj (h₁.symm.trans h₂)
  · obtain ⟨F, hF, hF'⟩ := h.sel S
    refine ⟨fun i ↦ {b | F i.1 i.2 b ∧ b ∈ S ∧ ∃ n, R b b i.1 i.2 n}, fun i ↦ ?_,
      fun i b hb ↦ hb.2, fun a ↦ ?_⟩
    · exact Set.Subsingleton.finite fun b hb b' hb' ↦ hF _ _ _ _ hb'.1 hb.1
    · obtain ⟨l, hl⟩ := hF' a
      refine ⟨l, fun i hi hli ↦ ⟨fun ha x hx ↦ ?_, fun ha ↦ ?_⟩⟩
      · obtain ⟨b, hb, hf, n, hn⟩ := (hl i.1 i.2 hli hi).1 ha
        obtain ⟨-, t, ht⟩ := h.word_eq hn
        refine mem_iUnion₂.2 ⟨b, ⟨hf, hb, n, h.self hn⟩, ?_⟩
        change x ∈ (level A i.2).cone (word R a i) at hx
        rw [ht] at hx
        exact (level A i.2).nested _ _ hx
      · exact eq_empty_of_forall_notMem fun b hb ↦ (hl i.1 i.2 hli hi).2 ha b hb.1

/-- The ladders on compact trees. -/
theorem exists_system : ∃ G : LSys A (B × ℕ), ∀ i x, {w | x ∈ (G.L i).cone w}.Finite := by
  obtain ⟨G, -, hG⟩ := h.exists_system_with_labels
  exact ⟨G, hG⟩

end Ladders

/-- An unbounded set in the membership order is infinite. -/
theorem infinite_of_unbounded {T : Set ZFSet.{0}} (hne : T.Nonempty)
    (h : ∀ a ∈ T, ∃ b ∈ T, a ∈ b) : T.Infinite := by
  intro hf
  obtain ⟨a, ha, hmax⟩ := hf.exists_maximalFor ZFSet.rank T hne
  obtain ⟨b, hb, hab⟩ := h a ha
  exact (hmax hb (ZFSet.rank_lt_of_mem hab).le).not_gt (ZFSet.rank_lt_of_mem hab)

/-- Ladders on types, retaining the bound on the sizes of the tips and levels. -/
theorem exists_ladders_at {O Q : ZFSet.{0}} (h : LadderAt univ ZFSet.omega O Q) :
    ∃ (A : Type) (R : A → A → Shrink.{0} O → ℕ → ℕ → Prop),
      Nonempty (A ↪ Shrink.{0} O) ∧ Ladders A (Shrink.{0} O) R := by
  classical
  obtain ⟨hcoh, ⟨hfunc, hunb⟩, hsel, hcr⟩ := h
  -- small copies of the elements of `O`
  let B := Shrink.{0} O
  let e : B → ZFSet.{0} := fun b ↦ ((equivShrink O).symm b).val
  have he : ∀ b, e b ∈ O := fun b ↦ ((equivShrink O).symm b).property
  have hinj : Function.Injective e := fun _ _ h ↦ (equivShrink O).symm.injective (Subtype.ext h)
  have hsurj : ∀ x ∈ O, ∃ b, e b = x := fun x hx ↦ ⟨equivShrink O ⟨x, hx⟩, by simp [e]⟩
  let nn : ℕ → ZFSet.{0} := Forcing.zfNat
  have hnn : ∀ n, nn n ∈ ZFSet.omega := Forcing.zfNat_mem_omega
  let R₀ : Rel := fun b a β k n ↦ tup b a β k n ∈ Q
  let A := {b : B // IsTip O ZFSet.omega R₀ (e b)}
  let R : A → A → B → ℕ → ℕ → Prop := fun b a β k n ↦
    R₀ (e b.val) (e a.val) (e β) (nn k) (nn n)
  have hlev : ∀ (a : A) β k, OnLev ZFSet.omega R₀ (e a.val) (e β) (nn k) ↔ ∃ n, R a a β k n :=
    fun a β k ↦ exists_om
  have hA : ∀ x ∈ O, ∀ β ∈ O, ∀ k ∈ ZFSet.omega, OnLev ZFSet.omega R₀ x β k →
      ∃ a : A, e a.val = x := by
    intro x hx β hβ k hk hl
    obtain ⟨b, rfl⟩ := hsurj x hx
    exact ⟨⟨b, β, hβ, k, hk, hl⟩, rfl⟩
  have hc : ∀ {b a : A} {β k n}, R b a β k n → _ := fun {b a β k n} hr ↦
    hcoh _ (he b.val) _ (he a.val) _ (he β) _ (hnn k) _ (hnn n) hr
  refine ⟨A, R, ⟨⟨Subtype.val, Subtype.val_injective⟩⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun hr ↦ Forcing.zfNat_mem_zfNat_iff _ _ |>.1 (hc hr).1
  · exact fun hr ↦ (hc hr).2.2.1
  · exact fun hr hr' ↦ Subtype.ext (hinj ((hc hr).2.2.2.1 _ (he _) hr'))
  · intro b a β k n hr c m
    refine ((hc hr).2.2.2.2 _ (he c.val) _ (hnn m)).trans (and_congr_right fun _ ↦ ?_)
    rw [Forcing.zfNat_mem_zfNat_iff, nat_inj, le_iff_lt_or_eq]
  · exact fun {a β β' k} hr hr' ↦ hinj (hfunc _ (he a.val) _ (he β) _ (hnn k) _ (he β')
      ((hlev a β k).2 hr) ((hlev a β' k).2 hr'))
  · intro a l
    obtain ⟨β, hβ, k, hk, hlk, hl⟩ := hunb _ (he a.val) a.property _ (hnn l)
    obtain ⟨β, rfl⟩ := hsurj β hβ
    obtain ⟨k, rfl⟩ := Forcing.mem_omega_iff.1 hk
    exact ⟨β, k, ((Forcing.zfNat_mem_zfNat_iff _ _).1 hlk).le, (hlev a β k).1 hl⟩
  · intro S
    obtain ⟨F, -, hF, hF'⟩ := hsel (ZFSet.sep (fun x ↦ ∃ a ∈ S, e a.val = x) O) trivial
    have hS : ∀ a : A, e a.val ∈ ZFSet.sep (fun x ↦ ∃ a ∈ S, e a.val = x) O ↔ a ∈ S := by
      intro a
      rw [ZFSet.mem_sep]
      exact ⟨fun ⟨_, b, hb, hab⟩ ↦ Subtype.ext (hinj hab) ▸ hb, fun ha ↦ ⟨he _, a, ha, rfl⟩⟩
    refine ⟨fun β k b ↦ trip (e β) (nn k) (e b.val) ∈ F, fun β k b b' hb hb' ↦ Subtype.ext
      (hinj (hF _ (he β) _ (hnn k) _ (he b.val) _ (he b'.val) hb hb')), fun a ↦ ?_⟩
    obtain ⟨l, hl, h⟩ := hF' _ (he a.val)
    obtain ⟨l, rfl⟩ := Forcing.mem_omega_iff.1 hl
    refine ⟨l + 1, fun β k hlk hr ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := h _ (he β) _ (hnn k) ((Forcing.zfNat_mem_zfNat_iff _ _).2 hlk)
      ((hlev a β k).2 hr)
    refine ⟨fun ha ↦ ?_, fun ha b ↦ h₂ (fun h ↦ ha ((hS a).1 h)) _ (he b.val)⟩
    obtain ⟨x, -, hxS, hxF, hx⟩ := h₁ ((hS a).2 ha)
    obtain ⟨-, b, hb, rfl⟩ := ZFSet.mem_sep.1 hxS
    exact ⟨b, hb, hxF, exists_om.1 hx⟩
  · intro g hg
    let c : A → ZFSet.{0} := fun a ↦ trip (e a.val) (e (g a).1) (nn (g a).2)
    obtain ⟨β, hβ, k, hk, h⟩ := hcr (ZFSet.range c) trivial fun x hx ⟨β, hβ, k, hk, hl⟩ ↦ by
      obtain ⟨a, rfl⟩ := hA x hx β hβ k hk hl
      exact ⟨_, he _, _, hnn _, ZFSet.mem_range_self a, (hlev a _ _).2 (hg a)⟩
    obtain ⟨β, rfl⟩ := hsurj β hβ
    obtain ⟨k, rfl⟩ := Forcing.mem_omega_iff.1 hk
    have hfib : ∀ x, trip x (e β) (nn k) ∈ ZFSet.range c → ∃ a : A, g a = (β, k) ∧ e a.val = x := by
      intro x hx
      obtain ⟨a, ha⟩ := ZFSet.mem_range.1 hx
      simp only [c, ZFSet.pair_inj] at ha
      exact ⟨a, Prod.ext (hinj ha.2.1) (nat_inj.1 ha.2.2), ha.1⟩
    refine ⟨(β, k), Set.Infinite.of_image (fun a : A ↦ e a.val) (infinite_of_unbounded ?_ ?_)⟩
    · obtain ⟨x, -, -, hx⟩ := h _ (he β)
      obtain ⟨a, ha, -⟩ := hfib x hx
      exact ⟨_, a, ha, rfl⟩
    · rintro _ ⟨a, -, rfl⟩
      obtain ⟨x, -, hax, hx⟩ := h _ (he a.val)
      obtain ⟨b, hb, rfl⟩ := hfib x hx
      exact ⟨_, ⟨b, hb, rfl⟩, hax⟩

/-- The ladder principle provides ladders on types. -/
theorem exists_ladders (h : LadderPrinciple) : ∃ (A B : Type) (R : A → A → B → ℕ → ℕ → Prop),
    Ladders A B R := by
  obtain ⟨w, -, rfl, O, -, Q, -, hQ⟩ := h
  obtain ⟨A, R, -, hR⟩ := exists_ladders_at hQ
  exact ⟨A, Shrink.{0} O, R, hR⟩

/-- The ladder principle gives a completely normal Eberlein compactum with a nonparacompact
subspace. -/
theorem op4840_of_ladderPrinciple (h : LadderPrinciple) :
    OpenProblems.FrontierMined.ChFrontier39NotHparAndT5AndEberlein := by
  obtain ⟨A, B, R, hR⟩ := exists_ladders h
  obtain ⟨G, hG⟩ := hR.exists_system
  exact ⟨OnePoint (Sp G), inferInstance, inferInstance, inferInstance,
    not_hereditarilyParacompact G, completelyNormal G, eberlein G hG⟩

/-- The ladder principle gives the profile TBE-OP-5800. -/
theorem op5800_of_ladderPrinciple (h : LadderPrinciple) :
    OpenProblems.CompactProfiles.CompactProfile0000000011111100010000000110 :=
  OpenProblems.Resolved.CompactStarEquivalences.op4840_iff_op5800.mp
    (op4840_of_ladderPrinciple h)

end TopologyByExample.LadderCones
