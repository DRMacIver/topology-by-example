/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FilterLaver.CoidealTree
public import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.Model.Reachability

/-!
# Pure decisions and fusion for Laver forcing relative to coideals

A condition is changed at one sequence and above the sequences extending it by one term. This
gives the decision of properties by conditions with the same stem, for any family of coideals:
no diagonal intersections are used. For a fusion a definable step is repeated along the tree of the
finite sequences: for each sequence `t` a set of permitted terms is chosen inside that chosen for
the previous sequence, and it is used at `t` itself. So the terms permitted at a sequence are fixed
in one step, and the result is again a condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {A C D F G R S X Y s t u v x y k l p q x₀ : ZFSet.{u}}

/-! ### Recursion along finite sequences -/

omit [TransitiveModel N] in
/-- A definable relation between four sets can be applied to definable terms. -/
theorem app4 {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hE : DefinablePred N fun ρ ↦ E (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm N a) (hb : DefTerm N b)
    (hc : DefTerm N c) (hd : DefTerm N d) :
    DefinablePred N (fun ρ ↦ E (a ρ) (b ρ) (c ρ) (d ρ)) := by
  have h : DefinablePred N (fun ρ ↦ ∃ x ∈ N, x = a ρ ∧ ∃ y ∈ N, y = b ρ ∧
      ∃ z ∈ N, z = c ρ ∧ ∃ w ∈ N, w = d ρ ∧ E x y z w) := by
    refine .ex' (.and ha.graph (.ex' (.and hb.shift.graph (.ex' (.and hc.shift.shift.graph
      (.ex' (.and hd.shift.shift.shift.graph ?_)))))))
    exact (hE.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, h⟩ ↦
    h1 ▸ h2 ▸ h3 ▸ h4 ▸ h, fun h ↦ ⟨_, ha.mem ρ hρ, rfl, _, hb.mem ρ hρ, rfl, _, hc.mem ρ hρ, rfl,
      _, hd.mem ρ hρ, rfl, h⟩⟩

/-- A definable step can be repeated along all finite sequences. -/
private theorem exists_recursion_all (hX : X ∈ N) (hx : x₀ ∈ X)
    {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hE : DefinablePred N fun ρ ↦ E (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (hd : ∀ t ∈ finSeqs ZFSet.omega, ∀ x ∈ X, ∀ k ∈ ZFSet.omega, ∃ y ∈ X, E t x k y) :
    ∃ f ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) X f ∧ apply f ∅ = x₀ ∧
      ∀ t ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, E t (apply f t) k (apply f (snoc t k)) := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hP := prod_mem hF hX
  obtain ⟨g, hg, hgf, hgE⟩ := Singular.select_rel (prod_mem hP omega_mem) hX
    (R := fun z y ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ x ∈ X, ∃ k ∈ ZFSet.omega,
      z = ZFSet.pair (ZFSet.pair t x) k ∧ E t x k y)
    (.bex' (.const hF) (.bex' (.const hX) (.bex' (.const omega_mem) (.and (by zfdef)
      (app4 hE (.var 2) (.var 1) (.var 0) (.var 4)))))) fun z hz ↦ by
      obtain ⟨p, hp, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨t, ht, x, hx, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨y, hy, h⟩ := hd t ht x hx k hk
      exact ⟨y, hy, t, ht, x, hx, k, hk, rfl, h⟩
  obtain ⟨R, hR, hRP, hRi⟩ := exists_reachable_mem hP
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hx⟩)
    (E := fun a b ↦ ∃ k ∈ ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ∃ y ∈ X,
      b = ZFSet.pair (snoc t k) y ∧ (∃ x ∈ X, a = ZFSet.pair t x) ∧
        ZFSet.pair (ZFSet.pair a k) y ∈ g) (by
      zfdef [DefTerm.snoc (V := N) (.var 1) (.var 2)])
  have hgi := isFunction_of_isFunc hgf
  have key : ∀ t ∈ finSeqs ZFSet.omega, (∃ x ∈ X, ZFSet.pair t x ∈ R) ∧
      ∀ x y, ZFSet.pair t x ∈ R → ZFSet.pair t y ∈ R → x = y := by
    intro t ht
    refine seq_induction empty_mem_finSeqs_omega (P := fun t ↦ (∃ x ∈ X, ZFSet.pair t x ∈ R) ∧
      ∀ x y, ZFSet.pair t x ∈ R → ZFSet.pair t y ∈ R → x = y) ⟨⟨x₀, hx, ?_⟩, ?_⟩
      (fun t ht _ k hk ⟨⟨x, hx, hxR⟩, hu⟩ ↦ ?_) ht fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    · exact (hRi _ (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hx⟩)).mpr (.inl rfl)
    · have h0 {x} (h : ZFSet.pair ∅ x ∈ R) : x = x₀ := by
        rcases (hRi _ (hRP h)).mp h with h | ⟨_, _, k, _, t, _, y, _, he, _⟩
        · exact (ZFSet.pair_inj.mp h).2
        · have := (ZFSet.pair_inj.mp he).1
          exact (ZFSet.notMem_empty _ (this ▸ mem_snoc.mpr (.inl rfl))).elim
      exact fun x y h h' ↦ (h0 h).trans (h0 h').symm
    · have hz : ZFSet.pair (ZFSet.pair t x) k ∈ ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega) X)
          ZFSet.omega := ZFSet.pair_mem_prod.mpr ⟨hRP hxR, hk⟩
      obtain ⟨y, hy, -⟩ := hgf.2 _ hz
      have hyX := (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2
      refine ⟨⟨y, hyX, (hRi _ (ZFSet.pair_mem_prod.mpr ⟨snoc_mem_finSeqs ht hk, hyX⟩)).mpr
        (.inr ⟨_, hxR, k, hk, t, ht, y, hyX, rfl, ⟨x, hx, rfl⟩, hy⟩)⟩, ?_⟩
      have h0 {w} (h : ZFSet.pair (snoc t k) w ∈ R) : w = y := by
        rcases (hRi _ (hRP h)).mp h with h | ⟨a, ha, l, hl, u, hu', w', _, he, ⟨x', _, rfl⟩, hw⟩
        · have := (ZFSet.pair_inj.mp h).1
          exact (ZFSet.notMem_empty _ (this ▸ mem_snoc.mpr (.inl rfl))).elim
        · obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
          obtain rfl := snoc_stem_inj ht hu' hk hl he'
          obtain rfl := snoc_inj ht hk hl he'
          obtain rfl := hu _ _ ha hxR
          exact hgi.2 _ _ _ hw hy
      exact fun x y h h' ↦ (h0 h).trans (h0 h').symm
  have hRf : ZFSet.IsFunc (finSeqs ZFSet.omega) X R := ⟨hRP, fun t ht ↦ by
    obtain ⟨⟨x, -, hx⟩, hu⟩ := key t ht
    exact ⟨x, hx, fun y hy ↦ hu _ _ hy hx⟩⟩
  have hRfi := isFunction_of_isFunc hRf
  refine ⟨R, hR, hRf, apply_eq_of_mem hRfi ((hRi _ (ZFSet.pair_mem_prod.mpr
    ⟨empty_mem_finSeqs_omega, hx⟩)).mpr (.inl rfl)), fun t ht k hk ↦ ?_⟩
  have hs := snoc_mem_finSeqs ht hk
  have hp := pair_apply_mem hRfi ((dom_eq_of_isFunc hRf).symm ▸ hs)
  rcases (hRi _ (hRP hp)).mp hp with h | ⟨a, ha, l, hl, u, hu, w, _, he, ⟨x, _, rfl⟩, hw⟩
  · have := (ZFSet.pair_inj.mp h).1
    exact (ZFSet.notMem_empty _ (this ▸ mem_snoc.mpr (.inl rfl))).elim
  · obtain ⟨he, hw'⟩ := ZFSet.pair_inj.mp he
    obtain rfl := snoc_stem_inj ht hu hk hl he
    obtain rfl := snoc_inj ht hk hl he
    obtain ⟨t', _, x', _, k', _, h2, hE⟩ := hgE _ _ hw
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    rw [apply_eq_of_mem hRfi ha, hw']
    exact hE

/-- A definable step can be repeated along all finite sequences extending a given one. -/
theorem exists_recursion (hs : s ∈ finSeqs ZFSet.omega) (hX : X ∈ N) (hx : x₀ ∈ X)
    {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hE : DefinablePred N fun ρ ↦ E (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (hd : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ x ∈ X, ∀ k ∈ ZFSet.omega, ∃ y ∈ X, E t x k y) :
    ∃ f ∈ N, ZFSet.IsFunc (finSeqs ZFSet.omega) X f ∧ apply f s = x₀ ∧
      ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ k ∈ ZFSet.omega,
        E t (apply f t) k (apply f (snoc t k)) := by
  have hsN := seq_mem (N := N) hs
  have hxN := trans hX hx
  obtain ⟨f, hf, hff, hf0, hfE⟩ := exists_recursion_all hX hx
    (E := fun t x k y ↦ (s ⊆ t ∧ E t x k y) ∨ (¬ s ⊆ t ∧ y = x₀))
    (.or (.and (by zfdef) hE) (by zfdef)) fun t ht x hx' k hk ↦ by
      by_cases hst : s ⊆ t
      · obtain ⟨y, hy, h⟩ := hd t ht hst x hx' k hk
        exact ⟨y, hy, .inl ⟨hst, h⟩⟩
      · exact ⟨x₀, hx, .inr ⟨hst, rfl⟩⟩
  refine ⟨f, hf, hff, ?_, fun t ht hst k hk ↦
    ((hfE t ht k hk).resolve_right fun h ↦ h.1 hst).2⟩
  refine seq_induction empty_mem_finSeqs_omega (P := fun t ↦ t ⊆ s → apply f t = x₀) (fun _ ↦ hf0)
    (fun t ht _ k hk _ hts ↦ ?_) hs (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) fun _ h ↦ h
  exact ((hfE t ht k hk).resolve_left fun h ↦ not_snoc_subset fun _ hx ↦ h.1 (hts hx)).2

/-! ### Changing a condition above one sequence -/

variable (hC : Family N C)

include hC in
/-- Fewer terms may be permitted at one sequence, and above each of its extensions by one of the
terms remaining any stronger condition may be used. -/
theorem Body.exists_glue (hF : Body N C F) (ht : t ∈ finSeqs ZFSet.omega) (hA : A ∈ sectionOf C t)
    (hAF : A ⊆ sectionOf F t) {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    (hd : ∀ k ∈ A, ∃ G, Body N C G ∧ Thin (snoc t k) G F ∧ Q k G) :
    ∃ G, Body N C G ∧ Thin t G F ∧ sectionOf G t = A ∧
      ∀ k ∈ A, ∃ X, Body N C X ∧ Q k X ∧ Thin (snoc t k) G X := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have htN := seq_mem (N := N) ht
  have hFN := hF.mem
  have hAN : A ∈ N := (hC.coideal t ht).trans_mem hA
  have hAo : A ⊆ ZFSet.omega := fun k hk ↦ hF.omega (hAF hk)
  have hth := definable_thin (N := N)
  obtain ⟨g, hg, hgf, hgQ⟩ := Singular.select_rel hAN (bodies_mem hC.mem)
    (R := fun k G ↦ Thin (snoc t k) G F ∧ Q k G)
    (by zfdef [hth, hQ, DefTerm.snoc (V := N) (.const htN) (.var 0)]) fun k hk ↦ by
      obtain ⟨G, hG, h⟩ := hd k hk
      exact ⟨G, mem_bodies.mpr hG, h⟩
  let B := bodies N C
  have hBN : B ∈ N := bodies_mem hC.mem
  let G := ZFSet.pairSep (fun u l ↦ (u = t ∧ l ∈ A) ∨
    (∃ k ∈ A, snoc t k ⊆ u ∧ ∃ X ∈ B, ZFSet.pair k X ∈ g ∧ l ∈ sectionOf X u) ∨
      (u ≠ t ∧ (∀ k ∈ A, ¬ snoc t k ⊆ u) ∧ l ∈ sectionOf F u)) (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    zfdef [DefTerm.snoc (V := N) (.const htN) (.var 0), DefTerm.sectionOf (N :=
      N) (.var 0) (.var 2),
      DefTerm.sectionOf (N := N) (.const hFN) (.var 0)]) hFS omega_mem
  have hGi {u l} : l ∈ sectionOf G u ↔ u ∈ finSeqs ZFSet.omega ∧ l ∈ ZFSet.omega ∧
      ((u = t ∧ l ∈ A) ∨ (∃ k ∈ A, snoc t k ⊆ u ∧ ∃ X ∈ B, ZFSet.pair k X ∈ g ∧ l ∈ sectionOf X u) ∨
        (u ≠ t ∧ (∀ k ∈ A, ¬ snoc t k ⊆ u) ∧ l ∈ sectionOf F u)) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h⟩ ↦
      ⟨_, h1, _, h2, rfl, h⟩⟩)
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h⟩
  have hGt : sectionOf G t = A := ZFSet.ext fun l ↦ by
    refine hGi.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, fun h ↦ ⟨ht, hAo h, .inl ⟨rfl, h⟩⟩⟩
    rcases h with h | ⟨k, _, h, _⟩ | h
    · exact h.2
    · exact (not_snoc_subset h).elim
    · exact (h.1 rfl).elim
  have hGk {u k X} (hu : u ∈ finSeqs ZFSet.omega) (hk : k ∈ A) (hku : snoc t k ⊆ u)
      (hX : ZFSet.pair k X ∈ g) : sectionOf G u = sectionOf X u := ZFSet.ext fun l ↦ by
    have hXB := (ZFSet.pair_mem_prod.mp (hgf.1 hX)).2
    refine hGi.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, fun h ↦ ⟨hu, (mem_bodies.mp hXB).omega h, .inr (.inl
      ⟨k, hk, hku, X, hXB, hX, h⟩)⟩⟩
    rcases h with ⟨rfl, _⟩ | ⟨k', _, h, X', _, hX', hl⟩ | h
    · exact (not_snoc_subset hku).elim
    · obtain rfl := snoc_index_eq_of_subset hu hku h
      obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ hX hX'
      exact hl
    · exact (h.2.1 k hk hku).elim
  have hGF {u} (hu : u ∈ finSeqs ZFSet.omega) (hne : u ≠ t) (h : ∀ k ∈ A, ¬ snoc t k ⊆ u) :
      sectionOf G u = sectionOf F u := ZFSet.ext fun l ↦ by
    refine hGi.trans ⟨fun ⟨_, _, h'⟩ ↦ ?_, fun h' ↦ ⟨hu, hF.omega h', .inr (.inr ⟨hne, h, h'⟩)⟩⟩
    rcases h' with h' | ⟨k, hk, h', _⟩ | h'
    · exact (hne h'.1).elim
    · exact (h k hk h').elim
    · exact h'.2.2
  have hgk {k} (hk : k ∈ A) : ∃ X, ZFSet.pair k X ∈ g ∧ Body N C X := by
    obtain ⟨X, hX, -⟩ := hgf.2 k hk
    exact ⟨X, hX, mem_bodies.mp (ZFSet.pair_mem_prod.mp (hgf.1 hX)).2⟩
  refine ⟨G, ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩, fun u hu htu ↦ ?_, hGt, fun k hk ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · by_cases hut : u = t
    · rw [hut, hGt]
      exact hA
    by_cases h : ∃ k ∈ A, snoc t k ⊆ u
    · obtain ⟨k, hk, hku⟩ := h
      obtain ⟨X, hX, hXb⟩ := hgk hk
      rw [hGk hu hk hku hX]
      exact hXb.part u hu
    · push Not at h
      rw [hGF hu hut h]
      exact hF.part u hu
  · by_cases hut : u = t
    · rw [hut, hGt]
      exact hAF
    by_cases h : ∃ k ∈ A, snoc t k ⊆ u
    · obtain ⟨k, hk, hku⟩ := h
      obtain ⟨X, hX, -⟩ := hgk hk
      rw [hGk hu hk hku hX]
      exact (hgQ _ _ hX).1 u hu hku
    · push Not at h
      rw [hGF hu hut h]
  · obtain ⟨X, hX, hXb⟩ := hgk hk
    refine ⟨X, hXb, (hgQ _ _ hX).2, fun u hu hku ↦ ?_⟩
    rw [hGk hu hk hku hX]

/-- A property of conditions which passes to stronger conditions with the same stem. -/
def Hereditary (N : Set ZFSet.{u}) (C : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, ∀ F G, Body N C F → Body N C G → Thin t G F → Q t F → Q t G

/-- A property of conditions which passes from the conditions with one more term to a
condition. -/
def Joinable (N : Set ZFSet.{u}) (C : ZFSet.{u}) (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, ∀ F, Body N C F → (∀ k ∈ sectionOf F t, Q (snoc t k) F) → Q t F

include hC in
/-- **Pure decision.** A hereditary and joinable property holds for some condition with the given
stem, or some condition with this stem has no stronger condition with the property. -/
theorem Body.pure_decision {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    (hh : Hereditary N C Q) (hj : Joinable N C Q) (hF : Body N C F)
    (hs : s ∈ finSeqs ZFSet.omega) :
    (∃ G, Body N C G ∧ Thin s G F ∧ Q s G) ∨ ∃ G, Body N C G ∧ Thin s G F ∧
      ∀ t ∈ finSeqs ZFSet.omega, Reach s G t → ∀ X, Body N C X → Thin t X F → ¬ Q t X := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hFN := hF.mem
  have hBN : bodies N C ∈ N := bodies_mem hC.mem
  have hth := definable_thin (N := N)
  let Good (t : ZFSet.{u}) := ∃ G ∈ bodies N C, Thin t G F ∧ Q t G
  have hgd : Definable1 N Good := by
    unfold Good
    zfdef [hth, hQ]
  by_cases hgs : Good s
  · obtain ⟨G, hG, h⟩ := hgs
    exact .inl ⟨G, mem_bodies.mp hG, h⟩
  refine .inr ?_
  let G := ZFSet.pairSep (fun u l ↦ l ∈ sectionOf F u ∧ (Good u ∨ ¬ Good (snoc u l)))
    (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    zfdef [hgd, DefTerm.snoc (V := N) (.var 0) (.var 1), DefTerm.sectionOf (N :=
      N) (.const hFN) (.var 0)])
    hFS omega_mem
  have hGi {u l} (hu : u ∈ finSeqs ZFSet.omega) :
      l ∈ sectionOf G u ↔ l ∈ sectionOf F u ∧ (Good u ∨ ¬ Good (snoc u l)) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun h ↦
      ⟨_, hu, _, hF.omega h.1, rfl, h⟩⟩)
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hGb : Body N C G := by
    refine ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    by_cases hg : Good u
    · have : sectionOf G u = sectionOf F u :=
        ZFSet.ext fun l ↦ (hGi hu).trans (and_iff_left (.inl hg))
      rw [this]
      exact hF.part u hu
    have huN := seq_mem (N := N) hu
    let Y := ZFSet.sep (fun k ↦ Good (snoc u k)) ZFSet.omega
    have hY : Y ∈ N := sep_mem_of_definable
      (by zfdef [hgd, DefTerm.snoc (V := N) (.const huN) (.var 0)]) omega_mem
    rcases (hC.coideal u hu).split _ (hF.part u hu) Y hY with h | h
    · refine (hg ?_).elim
      obtain ⟨X, hX, hXF, hXu, hXk⟩ := hF.exists_glue hC hu h
        (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (Q := fun k X ↦ Q (snoc u k) X)
        (by zfdef [hQ, DefTerm.snoc (V := N) (.const huN) (.var 0)]) fun k hk ↦ by
          obtain ⟨X, hX, h⟩ := (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hk).2).2
          exact ⟨X, mem_bodies.mp hX, h⟩
      refine ⟨X, mem_bodies.mpr hX, hXF, hj u hu X hX fun k hk ↦ ?_⟩
      rw [hXu] at hk
      obtain ⟨Z, hZ, hZQ, hXZ⟩ := hXk k hk
      exact hh _ (snoc_mem_finSeqs hu (hF.omega (ZFSet.mem_inter.mp hk).1)) Z X hZ hX hXZ hZQ
    · have : sectionOf G u = sectionOf F u \ Y := ZFSet.ext fun l ↦ by
        refine (hGi hu).trans (Iff.trans ?_ ZFSet.mem_sdiff.symm)
        refine and_congr_right fun hl ↦ (or_iff_right hg).trans (not_congr ?_)
        exact ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hF.omega hl, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩
      rw [this]
      exact h
  refine ⟨G, hGb, fun u hu _ l hl ↦ ((hGi hu).mp hl).1, fun t ht hst X hX hXF hQX ↦ ?_⟩
  refine hst.rec_on hs ht (P := fun t ↦ ¬ Good t) hgs (fun t ht _ k _ hk ih ↦
    (((hGi ht).mp hk).2).resolve_left ih) ⟨X, mem_bodies.mpr hX, hXF, hQX⟩

/-! ### Fusion -/

/-- **Diagonal of a tree of conditions.** If a set of permitted terms is given for each sequence,
inside those of its initial segments, one takes at each sequence the terms which its own set
permits. -/
theorem Body.exists_diagonal (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega) (hS : S ∈ N)
    (hSb : ∀ X ∈ S, Body N C X) {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc (finSeqs ZFSet.omega) S f)
    (h1 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ k ∈ ZFSet.omega,
      Thin (snoc t k) (apply f (snoc t k)) (apply f t)) :
    ∃ G, Body N C G ∧ ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t →
      sectionOf G t = sectionOf (apply f t) t ∧ Thin t G (apply f t) := by
  have hFq : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hFN := hF.mem
  have hsN := seq_mem (N := N) hs
  have hfS {t} (ht : t ∈ finSeqs ZFSet.omega) : apply f t ∈ S := apply_mem_codomain hff ht
  have h2 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ u ∈ finSeqs ZFSet.omega, t ⊆ u →
      Thin u (apply f u) (apply f t) := by
    intro t ht hst u hu htu
    refine seq_induction ht (P := fun u ↦ Thin u (apply f u) (apply f t)) .refl
      (fun u hu htu k hk ih ↦ ?_) hu htu
    exact (h1 u hu (fun _ h ↦ htu (hst h)) k hk).trans (ih.mono (subset_snoc _ _))
  let G := ZFSet.pairSep (fun u l ↦ (s ⊆ u ∧ ∃ X ∈ S, ZFSet.pair u X ∈ f ∧ l ∈ sectionOf X u) ∨
    (¬ s ⊆ u ∧ l ∈ sectionOf F u)) (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    zfdef [DefTerm.sectionOf (N := N) (.var 0) (.var 1), DefTerm.sectionOf (N :=
      N) (.const hFN) (.var 0)])
    hFq omega_mem
  have hGi {u l} (hu : u ∈ finSeqs ZFSet.omega) : l ∈ sectionOf G u ↔ l ∈ ZFSet.omega ∧
      ((s ⊆ u ∧ ∃ X ∈ S, ZFSet.pair u X ∈ f ∧ l ∈ sectionOf X u) ∨
      (¬ s ⊆ u ∧ l ∈ sectionOf F u)) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨_, hu, _, h.1, rfl, h.2⟩⟩)
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h2, h⟩
  have hfi := isFunction_of_isFunc hff
  have hGs {u} (hu : u ∈ finSeqs ZFSet.omega) (hsu : s ⊆ u) : sectionOf G u =
    sectionOf (apply f u) u :=
    ZFSet.ext fun l ↦ by
      refine (hGi hu).trans ⟨fun ⟨_, h⟩ ↦ ?_, fun h ↦ ⟨(hSb _ (hfS hu)).omega h, .inl
        ⟨hsu, _, hfS hu, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hu), h⟩⟩⟩
      obtain ⟨-, X, -, hX, hl⟩ := h.resolve_right fun h ↦ h.1 hsu
      rwa [apply_eq_of_mem hfi hX]
  have hGb : Body N C G := by
    refine ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    by_cases hsu : s ⊆ u
    · rw [hGs hu hsu]
      exact (hSb _ (hfS hu)).part u hu
    · have : sectionOf G u = sectionOf F u := ZFSet.ext fun l ↦ (hGi hu).trans
        ⟨fun ⟨_, h⟩ ↦ (h.resolve_left fun h ↦ hsu h.1).2, fun h ↦ ⟨hF.omega h, .inr ⟨hsu, h⟩⟩⟩
      rw [this]
      exact hF.part u hu
  refine ⟨G, hGb, fun t ht hst ↦ ⟨hGs ht hst, fun u hu htu ↦ ?_⟩⟩
  rw [hGs hu fun _ h ↦ htu (hst h)]
  exact h2 t ht hst u hu htu u hu fun _ h ↦ h

/-- **Fusion.** A hereditary property which can be reached by permitting fewer terms, inside a set
of sets of permitted terms, holds for one condition at all sequences which are reached. -/
theorem Body.fusion (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q) (hh : Hereditary N C Q)
    (hS : S ∈ N) (hSb : ∀ X ∈ S, Body N C X) (hFS : F ∈ S)
    (hd : ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ X ∈ S, Thin t X F →
      ∃ Y ∈ S, Thin t Y X ∧ Q t Y) :
    ∃ G, Body N C G ∧ Thin s G F ∧ ∀ t ∈ finSeqs ZFSet.omega, Reach s G t → Q t G := by
  have hFq : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hFN := hF.mem
  have hsN := seq_mem (N := N) hs
  have hth := definable_thin (N := N)
  have hre := definable_reach (N := N)
  obtain ⟨X₀, hX₀, hX₀F, hX₀Q⟩ := hd s hs .refl F hFS .refl
  obtain ⟨f, hf, hff, hfs, hfE⟩ := exists_recursion hs hS hX₀
    (E := fun t x k y ↦ Thin t x F → Thin (snoc t k) y x ∧
      (Reach s F (snoc t k) → Q (snoc t k) y))
    (by zfdef [hth, hre, hQ, DefTerm.snoc (V := N) (.var 0) (.var 2)]) fun t ht hst X hX k hk ↦ by
      by_cases h : Thin t X F ∧ Reach s F (snoc t k)
      · obtain ⟨Y, hY, h1, h2⟩ := hd _ (snoc_mem_finSeqs ht hk) h.2 X hX
          (h.1.mono (subset_snoc _ _))
        exact ⟨Y, hY, fun _ ↦ ⟨h1, fun _ ↦ h2⟩⟩
      · exact ⟨X, hX, fun h' ↦ ⟨.refl, fun h'' ↦ (h ⟨h', h''⟩).elim⟩⟩
  have hfS {t} (ht : t ∈ finSeqs ZFSet.omega) : apply f t ∈ S := apply_mem_codomain hff ht
  have h1 : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t →
      Thin t (apply f t) F ∧ (Reach s F t → Q t (apply f t)) := by
    intro t ht hst
    refine seq_induction hs (P := fun t ↦ Thin t (apply f t) F ∧
        (Reach s F t → Q t (apply f t)))
      (hfs ▸ ⟨hX₀F, fun _ ↦ hX₀Q⟩) (fun t ht hst k hk ih ↦ ?_) ht hst
    obtain ⟨h, h'⟩ := hfE t ht hst k hk ih.1
    exact ⟨h.trans (ih.1.mono (subset_snoc _ _)), h'⟩
  obtain ⟨G, hG, hGf⟩ := hF.exists_diagonal hs hS hSb hf hff fun t ht hst k hk ↦
    (hfE t ht hst k hk (h1 t ht hst).1).1
  have hGF : Thin s G F := (hGf s hs fun _ h ↦ h).2.trans (h1 s hs fun _ h ↦ h).1
  exact ⟨G, hG, hGF, fun t ht hst ↦ hh t ht _ G (hSb _ (hfS ht)) hG (hGf t ht hst.1).2
    ((h1 t ht hst.1).2 (hst.mono hGF))⟩

include hC in
/-- Fusion for countably many properties: densely below one condition each of them holds. -/
theorem Body.fusion_dense (hF : Body N C F) (hs : s ∈ finSeqs ZFSet.omega)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable3 N Q)
    (hh : ∀ n, Hereditary N C (Q n)) (hS : S ∈ N) (hSb : ∀ X ∈ S, Body N C X) (hFS : F ∈ S)
    (hd : ∀ n : ℕ, ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ X ∈ S, Thin t X F →
      ∃ Y ∈ S, Thin t Y X ∧ Q (zfNat n) t Y) :
    ∃ G, Body N C G ∧ Thin s G F ∧ ∀ (n : ℕ) r, (poset hC).Le r (ZFSet.pair s G) →
      ∃ t ∈ finSeqs ZFSet.omega, ∃ X, Body N C X ∧ (poset hC).Le (ZFSet.pair t X) r ∧
        Reach s G t ∧ Thin t X G ∧ Q (zfNat n) t X := by
  obtain ⟨G, hG, hGF, hGQ⟩ := hF.fusion hs (Q := fun t X ↦ ∀ i ∈ dom t, Q i t X)
    (by zfdef [hQ]) (fun t ht X Y hX hY hYX h i hi ↦ hh i t ht X Y hX hY hYX (h i hi)) hS hSb hFS
    fun t ht hst X hX hXF ↦ by
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
      have key (j : ℕ) : ∃ Y ∈ S, Thin t Y X ∧ ∀ i < j, Q (zfNat i) t Y := by
        induction j with
        | zero => exact ⟨X, hX, .refl, by simp⟩
        | succ j ih =>
          obtain ⟨Y, hY, hYX, hYQ⟩ := ih
          obtain ⟨Z, hZ, hZY, hZQ⟩ := hd j t ht hst Y hY (hYX.trans hXF)
          refine ⟨Z, hZ, hZY.trans hYX, fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · exact hh _ t ht Y Z (hSb _ hY) (hSb _ hZ) hZY (hYQ i hi)
          · exact hZQ
      obtain ⟨Y, hY, hYX, hYQ⟩ := key m
      refine ⟨Y, hY, hYX, fun i hi ↦ ?_⟩
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp (hm ▸ hi)
      exact hYQ i hi'
  refine ⟨G, hG, hGF, fun n r hr ↦ ?_⟩
  obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC hr
  obtain ⟨u, hu, htu, hnu⟩ := hX.exists_long hC ht n
  have hXG' := hXG.mono htu.1
  have hsu := hst.trans (htu.mono hXG) ht hu
  refine ⟨u, hu, X, hX, hX.le hC ht hX hu htu .refl, hsu, hXG', ?_⟩
  exact hh _ u hu G X hG hX hXG' (hGQ u hu hsu _ hnu)

end TopologyByExample.Forcing.CoidealTree
