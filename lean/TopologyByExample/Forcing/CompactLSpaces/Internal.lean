/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Theorems.CompactLSpaces.Principle
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.PartitionPromise.Fusion
import all TopologyByExample.Forcing.LindelofCones.Sentences
import all TopologyByExample.Forcing.SplittingCompacta.Bridge

/-!
# The nodes of a compact L-space in transitive models

The internal form of `TopologyByExample.CompactLSpaces.CompactLSpacePrinciple`. The nodes are given
by a set `S` of triples: `(d, n, x)` belongs to `S` if the node with number `n` at `d` has the value
`true` at `x`. Assignments of finite sets to nodes are sets of pairs, and families of nodes with
finite sets of points are sets of triples.

* `IsLSpaceNodes`: the four conditions in a transitive model.
* `CompactLSpaceIn`: the principle in a transitive model.
* `CompactLSpaceIn.exists_sentence`: a closed sentence which expresses the principle.
* `CompactLSpaceIn.compactLSpacePrinciple`: in the universe of all sets the internal form implies
  the principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs

namespace CompactLSpaces

/-- The set `c` is a finite subset of `o` in the class `T`, where `w` is the set of natural
numbers. -/
@[expose] def FinPart (T : Set ZFSet.{u}) (o w c : ZFSet.{u}) : Prop :=
  c ⊆ o ∧ ∃ n ∈ w, HasInjectionIn T c n

/-- The node with number `n` at `d` and the node with number `n'` at `d'` have the same value
at `x`. -/
@[expose] def Same (S d n d' n' x : ZFSet.{u}) : Prop := Tr S d n x ↔ Tr S d' n' x

/-- The set `S` of triples gives nodes of a compact L-space in the class `T`. Here `o` is the first
uncountable ordinal and `w` the set of natural numbers. -/
structure IsLSpaceNodes (T : Set ZFSet.{u}) (o w S : ZFSet.{u}) : Prop where
  /-- Initial parts of nodes are nodes. -/
  coherent : ∀ d ∈ o, ∀ e ∈ d, ∀ n ∈ w, ∃ k ∈ w, ∀ x ∈ o, x ∈ e ∨ x = e → Same S d n e k x
  /-- There is an active node at each ordinal. -/
  active : ∀ d ∈ o, ∃ n ∈ w, Tr S d n d
  /-- For almost all `d`, finitely many active nodes at `d` approximate all active nodes at `d` on a
  given finite set and on the set which belongs to their own initial part. -/
  reading : ∀ e ∈ o, ∀ U ∈ T,
    (∀ k ∈ w, ∃ c ∈ T, FinPart T o w c ∧ ∀ x ∈ o, ZFSet.pair k x ∈ U → x ∈ c) →
      ∃ b ∈ o, ∀ d ∈ o, b ∈ d → e ∈ d → ∀ a ∈ T, FinPart T o w a →
        ∃ N ∈ w, ∀ n ∈ w, Tr S d n d → ∃ j ∈ N, ∃ k ∈ N, Tr S d j d ∧
          (∀ x ∈ o, x ∈ e ∨ x = e → Same S d j e k x) ∧ (∀ x ∈ a, x ∈ d → Same S d n d j x) ∧
            ∀ x ∈ o, ZFSet.pair k x ∈ U → x ∈ e ∨ x = e → Same S d n d j x
  /-- In an uncountable family of active nodes with finite sets, one node agrees with a later one on
  its finite set, and the later one has a given value at the ordinal of the earlier one. -/
  linked : ∀ E ∈ T, (∀ d ∈ o, ∀ n ∈ w, ∀ a ∈ T, Tr E d n a → FinPart T o w a ∧ Tr S d n d) →
    (∀ b ∈ o, ∃ d ∈ o, ∃ n ∈ w, ∃ a ∈ T, b ∈ d ∧ Tr E d n a) → ∀ i ∈ T,
      ∃ d ∈ o, ∃ n ∈ w, ∃ a ∈ T, ∃ d' ∈ o, ∃ n' ∈ w, ∃ a' ∈ T, Tr E d n a ∧ Tr E d' n' a' ∧
        d ∈ d' ∧ (Tr S d' n' d ↔ i = ∅) ∧ ∀ x ∈ a, x ∈ d → Same S d' n' d n x

end CompactLSpaces

open TopologyByExample.Forcing.CompactLSpaces

/-- The transitive model `M` has nodes which give a compact L-space. -/
@[expose] def CompactLSpaceIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ S ∈ M, IsLSpaceNodes M (aleph1In M) ZFSet.omega S

/-! ### A sentence -/

namespace CompactLSpaces

open PureDelta0

private theorem finPart_def (o w c : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    FinPart T (ρ o) (ρ w) (ρ c)) :=
  (subset c o).toPureFormula.and (PureFormula.bex w (PureFormula.hasInjectionIn (c + 1) 0))

private theorem same_def (S d n d' n' x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Same (ρ S) (ρ d) (ρ n) (ρ d') (ρ n') (ρ x)) :=
  (delta0_tr S d n x).iff (delta0_tr S d' n' x)

private theorem below_def (o S e d n d' n' : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ x ∈ ρ o, x ∈ ρ e ∨ x = ρ e → Same (ρ S) (ρ d) (ρ n) (ρ d') (ρ n') x) :=
  ball o (((mem 0 (e + 1)).or (eq 0 (e + 1))).imp
    (same_def (S + 1) (d + 1) (n + 1) (d' + 1) (n' + 1) 0))

private theorem on_def (S a d d₁ n₁ d₂ n₂ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ x ∈ ρ a, x ∈ ρ d → Same (ρ S) (ρ d₁) (ρ n₁) (ρ d₂) (ρ n₂) x) :=
  ball a ((mem 0 (d + 1)).imp (same_def (S + 1) (d₁ + 1) (n₁ + 1) (d₂ + 1) (n₂ + 1) 0))

private theorem reading_def (o w S : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    ∀ e ∈ ρ o, ∀ U ∈ T,
    (∀ k ∈ ρ w, ∃ c ∈ T, FinPart T (ρ o) (ρ w) c ∧ ∀ x ∈ ρ o, ZFSet.pair k x ∈ U → x ∈ c) →
      ∃ b ∈ ρ o, ∀ d ∈ ρ o, b ∈ d → e ∈ d → ∀ a ∈ T, FinPart T (ρ o) (ρ w) a →
        ∃ N ∈ ρ w, ∀ n ∈ ρ w, Tr (ρ S) d n d → ∃ j ∈ N, ∃ k ∈ N, Tr (ρ S) d j d ∧
          (∀ x ∈ ρ o, x ∈ e ∨ x = e → Same (ρ S) d j e k x) ∧
          (∀ x ∈ a, x ∈ d → Same (ρ S) d n d j x) ∧
            ∀ x ∈ ρ o, ZFSet.pair k x ∈ U → x ∈ e ∨ x = e → Same (ρ S) d n d j x) := by
  have h₁ := PureFormula.ball.{u} (w + 2) (.ex ((finPart_def (o + 4) (w + 4) 0).and
    (ball (o + 4) ((pair_mem 2 0 3).imp (mem 0 1))).toPureFormula))
  -- the variables are e, U, b, d, a, N, n, j, k, x
  have h₂ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ (o + 9), ZFSet.pair (ρ 0) x ∈ ρ 7 →
      x ∈ ρ 8 ∨ x = ρ 8 → Same (ρ (S + 9)) (ρ 5) (ρ 2) (ρ 5) (ρ 1) x) :=
    ball (o + 9) ((pair_mem 1 0 8).imp (((mem 0 9).or (eq 0 9)).imp (same_def (S + 10) 6 3 6 2 0)))
  have h₃ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ N ∈ ρ (w + 5), ∀ n ∈ ρ (w + 5),
      Tr (ρ (S + 5)) (ρ 1) n (ρ 1) → ∃ j ∈ N, ∃ k ∈ N, Tr (ρ (S + 5)) (ρ 1) j (ρ 1) ∧
        (∀ x ∈ ρ (o + 5), x ∈ ρ 4 ∨ x = ρ 4 → Same (ρ (S + 5)) (ρ 1) j (ρ 4) k x) ∧
        (∀ x ∈ ρ 0, x ∈ ρ 1 → Same (ρ (S + 5)) (ρ 1) n (ρ 1) j x) ∧
        ∀ x ∈ ρ (o + 5), ZFSet.pair k x ∈ ρ 3 → x ∈ ρ 4 ∨ x = ρ 4 →
          Same (ρ (S + 5)) (ρ 1) n (ρ 1) j x) :=
    bex (w + 5) (ball (w + 6) ((delta0_tr (S + 7) 3 0 3).imp (bex 1 (bex 2
      ((delta0_tr (S + 9) 5 1 5).and ((below_def (o + 9) (S + 9) 8 5 1 8 0).and
        ((on_def (S + 9) 4 5 5 2 5 1).and h₂)))))))
  exact .ball o (.all (h₁.imp (.bex (o + 2) (.ball (o + 3) ((mem 1 0).toPureFormula.imp
    ((mem 3 0).toPureFormula.imp (.all ((finPart_def (o + 5) (w + 5) 0).imp
      h₃.toPureFormula))))))))

private theorem linked_def (o w S : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    ∀ E ∈ T, (∀ d ∈ ρ o, ∀ n ∈ ρ w, ∀ a ∈ T, Tr E d n a →
      FinPart T (ρ o) (ρ w) a ∧ Tr (ρ S) d n d) →
    (∀ b ∈ ρ o, ∃ d ∈ ρ o, ∃ n ∈ ρ w, ∃ a ∈ T, b ∈ d ∧ Tr E d n a) → ∀ i ∈ T,
      ∃ d ∈ ρ o, ∃ n ∈ ρ w, ∃ a ∈ T, ∃ d' ∈ ρ o, ∃ n' ∈ ρ w, ∃ a' ∈ T, Tr E d n a ∧
        Tr E d' n' a' ∧ d ∈ d' ∧ (Tr (ρ S) d' n' d ↔ i = ∅) ∧
          ∀ x ∈ a, x ∈ d → Same (ρ S) d' n' d n x) := by
  have h₁ := PureFormula.ball.{u} (o + 1) (.ball (w + 2) (.all
    ((delta0_tr 3 2 1 0).toPureFormula.imp ((finPart_def (o + 4) (w + 4) 0).and
      (delta0_tr (S + 4) 2 1 2).toPureFormula))))
  have h₂ := PureFormula.ball.{u} (o + 1) (.bex (o + 2) (.bex (w + 3) (.ex
    ((mem 3 2).and (delta0_tr 4 2 1 0)).toPureFormula)))
  -- the variables are E, i, d, n, a, d', n', a'
  have h₃ := PureFormula.all.{u} (.bex (o + 2) (.bex (w + 3) (.ex (.bex (o + 5) (.bex (w + 6) (.ex
    ((delta0_tr 7 5 4 3).and ((delta0_tr 7 2 1 0).and ((mem 5 2).and
      (((delta0_tr (S + 8) 2 1 5).iff (isEmpty 6)).and
        (on_def (S + 8) 3 5 2 1 5 4))))).toPureFormula))))))
  exact .all (h₁.imp (h₂.imp h₃))

private theorem isLSpaceNodes_def (o w S : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsLSpaceNodes T (ρ o) (ρ w) (ρ S)) := by
  have h₁ := (ball.{u} o (ball 0 (ball (w + 2) (bex (w + 3)
    (below_def (o + 4) (S + 4) 2 3 1 2 0))))).toPureFormula
  have h₂ := (ball.{u} o (bex (w + 1) (delta0_tr (S + 2) 1 0 1))).toPureFormula
  exact (h₁.and (h₂.and ((reading_def o w S).and (linked_def o w S)))).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, h₂, h₃, h₄⟩,
      fun h ↦ ⟨h.coherent, h.active, h.reading, h.linked⟩⟩

end CompactLSpaces

/-- A closed sentence expresses the principle in each transitive model. -/
theorem CompactLSpaceIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ CompactLSpaceIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1
    (P := fun T o w ↦ ∃ S ∈ T, IsLSpaceNodes T o w S) (.ex (isLSpaceNodes_def 1 2 0))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-! ### The universe -/

section Universe

open TopologyByExample.Forcing.SplittingCompacta OrdinalCombinatorics Set

local notation "ov" => SplittingCompacta.val

local notation "en" => SplittingCompacta.enc

private abbrev U : Set ZFSet.{0} := univ

private theorem finPart_enc (a : Finset OmegaOne) :
    FinPart U (aleph1In U) ZFSet.omega (en ov a) :=
  have h : {x | x ∈ en ov (a : Set OmegaOne)}.Finite :=
    (a.finite_toSet.image ov).subset fun _ hx ↦ mem_enc.mp hx
  ⟨fun _ hx ↦ let ⟨b, _, hb⟩ := mem_enc.mp hx; (mem_aleph1 _).mpr ⟨b, hb⟩,
    (isFiniteIn_iff_exists_hasInjectionIn_omega (mem_univ _)).mp
      (PartitionPromise.isFiniteIn_of_finite (mem_univ _) h)⟩

private theorem mem_enc_finset {a : Finset OmegaOne} {x : OmegaOne} :
    ov x ∈ en ov (a : Set OmegaOne) ↔ x ∈ a :=
  (code_mem_enc val_injective).trans Finset.mem_coe

private theorem val_mem (a : OmegaOne) : ov a ∈ aleph1In U := (mem_aleph1 _).mpr ⟨a, rfl⟩

private theorem mem_or_eq {x e : OmegaOne} : ov x ∈ ov e ∨ ov x = ov e ↔ x ≤ e := by
  rw [val_mem_val, val_injective.eq_iff, le_iff_lt_or_eq]

/-- The nodes which are given by a set of triples. -/
private noncomputable def nodes (S : ZFSet.{0}) (d : OmegaOne) (n : ℕ) (x : OmegaOne) : Bool :=
  @decide (Tr S (ov d) (zfNat n) (ov x)) (Classical.propDecidable _)

private theorem nodes_iff {S : ZFSet.{0}} {d x : OmegaOne} {n : ℕ} :
    nodes S d n x = true ↔ Tr S (ov d) (zfNat n) (ov x) :=
  @decide_eq_true_iff _ (Classical.propDecidable _)

private theorem nodes_eq_iff {S : ZFSet.{0}} {d d' x : OmegaOne} {n n' : ℕ} :
    nodes S d n x = nodes S d' n' x ↔
      Same S (ov d) (zfNat n) (ov d') (zfNat n') (ov x) :=
  @decide_eq_decide _ _ (Classical.propDecidable _) (Classical.propDecidable _)

private theorem reading_nodes {S : ZFSet.{0}} (h : IsLSpaceNodes U (aleph1In U) ZFSet.omega S)
    (e : OmegaOne) (u : ℕ → Finset OmegaOne) : ∃ b, ∀ d, b < d → e < d →
      ∀ a : Finset OmegaOne, ∃ N : ℕ, ∀ n, nodes S d n d = true → ∃ j < N, ∃ k < N,
        nodes S d j d = true ∧ (∀ x ≤ e, nodes S d j x = nodes S e k x) ∧
          (∀ x ∈ a, x < d → nodes S d n x = nodes S d j x) ∧
            ∀ x ∈ u k, x ≤ e → nodes S d n x = nodes S d j x := by
  let V : ZFSet.{0} := ZFSet.range fun p : {p : ℕ × OmegaOne // p.2 ∈ u p.1} ↦
    ZFSet.pair (zfNat p.val.1) (ov p.val.2)
  have hV {k x} : ZFSet.pair (zfNat k) (ov x) ∈ V ↔ x ∈ u k := by
    refine ZFSet.mem_range.trans ⟨?_, fun h ↦ ⟨⟨(k, x), h⟩, rfl⟩⟩
    rintro ⟨⟨⟨k', x'⟩, hx⟩, he⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    exact zfNat_injective h1 ▸ val_injective h2 ▸ hx
  obtain ⟨b, hb, h⟩ := h.reading _ (val_mem e) V (mem_univ _) fun k hk ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨_, mem_univ _, finPart_enc (u k), fun x hx hkx ↦ ?_⟩
    obtain ⟨x, rfl⟩ := (mem_aleph1 x).mp hx
    exact mem_enc_finset.mpr (hV.mp hkx)
  obtain ⟨b, rfl⟩ := (mem_aleph1 b).mp hb
  refine ⟨b, fun d hbd hed a ↦ ?_⟩
  obtain ⟨N, hN, h⟩ := h _ (val_mem d) (val_mem_val.mpr hbd) (val_mem_val.mpr hed) _ (mem_univ _)
    (finPart_enc a)
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  refine ⟨N, fun n hn ↦ ?_⟩
  obtain ⟨j, hj, k, hk, h1, h2, h3, h4⟩ := h _ (zfNat_mem_omega n) (nodes_iff.mp hn)
  obtain ⟨j, hjN, rfl⟩ := mem_zfNat_nat_iff.mp hj
  obtain ⟨k, hkN, rfl⟩ := mem_zfNat_nat_iff.mp hk
  exact ⟨j, hjN, k, hkN, nodes_iff.mpr h1,
    fun x hx ↦ nodes_eq_iff.mpr (h2 _ (val_mem x) (mem_or_eq.mpr hx)),
    fun x hx hxd ↦ nodes_eq_iff.mpr (h3 _ (mem_enc_finset.mpr hx) (val_mem_val.mpr hxd)),
    fun x hx hxe ↦ nodes_eq_iff.mpr (h4 _ (val_mem x) (hV.mpr hx) (mem_or_eq.mpr hxe))⟩

private theorem linked_nodes {S : ZFSet.{0}} (h : IsLSpaceNodes U (aleph1In U) ZFSet.omega S)
    (E : Set (OmegaOne × ℕ × Finset OmegaOne)) (hE : ∀ o ∈ E, nodes S o.1 o.2.1 o.1 = true)
    (hu : ∀ b, ∃ o ∈ E, b < o.1) (i : Bool) : ∃ o ∈ E, ∃ p ∈ E, o.1 < p.1 ∧
      nodes S p.1 p.2.1 o.1 = i ∧
        ∀ x ∈ o.2.2, x < o.1 → nodes S p.1 p.2.1 x = nodes S o.1 o.2.1 x := by
  let V : ZFSet.{0} := ZFSet.range fun o : E ↦
    ZFSet.pair (ov o.val.1) (ZFSet.pair (zfNat o.val.2.1) (en ov o.val.2.2))
  have hV {d n a} (h : Tr V d n a) : ∃ o ∈ E, d = ov o.1 ∧ n = zfNat o.2.1 ∧
      a = en ov o.2.2 := by
    obtain ⟨o, he⟩ := ZFSet.mem_range.mp h
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    exact ⟨o, o.property, h1.symm, h2.symm, h3.symm⟩
  obtain ⟨d, -, n, -, a, -, d', -, n', -, a', -, h1, h2, h3, h4, h5⟩ := h.linked V (mem_univ _)
    (fun d _ n _ a _ hV' ↦ by
      obtain ⟨o, ho, rfl, rfl, rfl⟩ := hV hV'
      exact ⟨finPart_enc _, nodes_iff.mp (hE o ho)⟩)
    (fun b hb ↦ by
      obtain ⟨b, rfl⟩ := (mem_aleph1 b).mp hb
      obtain ⟨o, ho, hbo⟩ := hu b
      exact ⟨_, val_mem o.1, _, zfNat_mem_omega o.2.1, _, mem_univ _, val_mem_val.mpr hbo,
        ZFSet.mem_range.mpr ⟨⟨o, ho⟩, rfl⟩⟩)
    (if i = true then ∅ else {∅}) (mem_univ _)
  obtain ⟨o, ho, rfl, rfl, rfl⟩ := hV h1
  obtain ⟨p, hp, rfl, rfl, rfl⟩ := hV h2
  refine ⟨o, ho, p, hp, val_mem_val.mp h3, ?_, fun x hx hxo ↦ nodes_eq_iff.mpr
    (h5 _ (mem_enc_finset.mpr hx) (val_mem_val.mpr hxo))⟩
  rw [Bool.eq_iff_iff, nodes_iff, h4]
  cases i with
  | true => simp only [ite_true]
  | false =>
    simp only [Bool.false_eq_true, ite_false, iff_false]
    exact fun h ↦ ZFSet.notMem_empty ∅ (h.subst (motive := (∅ ∈ ·)) (ZFSet.mem_singleton.mpr rfl))

/-- **The principle in the universe.** If the internal form holds in the universe of all sets, then
the principle holds. -/
theorem CompactLSpaceIn.compactLSpacePrinciple (h : CompactLSpaceIn (univ : Set ZFSet.{0})) :
    TopologyByExample.CompactLSpaces.CompactLSpacePrinciple := by
  obtain ⟨S, -, h⟩ := h
  refine ⟨nodes S, ⟨fun e d hed n ↦ ?_, fun d ↦ ?_, reading_nodes h, linked_nodes h⟩⟩
  · obtain ⟨k, hk, hn⟩ := h.coherent _ (val_mem d) _ (val_mem_val.mpr hed) _ (zfNat_mem_omega n)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, fun x hx ↦ nodes_eq_iff.mpr (hn _ (val_mem x) (mem_or_eq.mpr hx))⟩
  · obtain ⟨n, hn, h⟩ := h.active _ (val_mem d)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, nodes_iff.mpr h⟩

open TopologicalSpace in
/-- If the internal form holds in the universe, then some perfectly normal compact Hausdorff space
is not separable. -/
theorem CompactLSpaceIn.not_forall_separableSpace (h : CompactLSpaceIn (univ : Set ZFSet.{0})) :
    ¬∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → PerfectlyNormalSpace X →
      SeparableSpace X :=
  h.compactLSpacePrinciple.not_forall_separableSpace

end Universe

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.CompactLSpaceIn.not_forall_separableSpace
assert_standard_axioms TopologyByExample.Forcing.CompactLSpaceIn.exists_sentence
