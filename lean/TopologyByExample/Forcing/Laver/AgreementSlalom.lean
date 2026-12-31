/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeGeneric
public import TopologyByExample.Forcing.Laver.PureFusion
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Avoidance of slaloms after one Laver step

A slalom bounded by the Laver real and of ground-model width catches only countably many members of
a family of bounded functions with separated coordinate classes, after reindexing by the Laver real.
The countable exceptional set and an injection of it into `ω` both belong to the ground model.

The decisions of conditions about a name for the slalom form a relation in the model. At each child
of a node only finitely many lists are possible, so a pure extension decides one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

/-! ### The decision relation of a slalom name

Tag each forced graph pair of a slalom by its coordinate, the
condition forcing it and a candidate successor index. The relation
belongs to the model by definability of atomic membership forcing. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {τ n V a k : ZFSet.{u}}

/-- The condition forces the graph pair `(n,a)` into the name `τ`. -/
def Entry (M : Set ZFSet.{u}) [TransitiveModel M] (τ n a V : ZFSet.{u}) : Prop :=
  ForcesMem (laverPoset M) V (check (laverPoset M).one (ZFSet.pair n a)) τ

/-- Definability of a forced graph entry, uniformly in the coordinate,
list and condition. -/
theorem definable_entry (hτ : τ ∈ M) (n a V : ℕ) :
    DefinablePred M fun ρ ↦ Entry M τ (ρ n) (ρ a) (ρ V) := by
  let P := laverPoset M
  have hd : DefinablePred M (fun ρ ↦ ∃ p ∈ M, p = ZFSet.pair (ρ n) (ρ a) ∧
      ∃ σ ∈ M, σ = check P.one p ∧ ForcesMem P (ρ V) σ τ) :=
    DefinablePred.ex ((Delta0Pred.isPair trans nonempty (n + 1) (a + 1) 0).toDefinable.and
      (DefinablePred.ex (((definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0)).and
        (((definable3_forcesMem P).reindex (fun | 0 => V + 3 | 1 => 1 | _ => 0)).spec hτ))))
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  have hp := pair_mem (hρ n) (hρ a)
  exact ⟨_, hp, rfl, _, check_mem P.one_mem hp, rfl, h⟩

/-- Reading an entry in the generic extension is equivalent to a
condition in the filter forcing it. -/
theorem entry_iff {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (hτ : τ ∈ M) (hname : IsName (laverP M) τ) (hn : n ∈ M) (ha : a ∈ M) :
    ZFSet.pair n a ∈ val G τ ↔ ∃ V ∈ G, Entry M τ n a V := by
  have h := truth_mem hG (check_mem (laverPoset M).one_mem (pair_mem hn ha)) hτ
    (isName_check (laverPoset M).one_mem_P (ZFSet.pair n a)) hname
  rw [val_check hG.one_mem] at h
  exact h

/-- All tags associated to the forced graph pairs of `τ`, using the
internal power set of ω as the possible lists. -/
noncomputable def decisions (M : Set ZFSet.{u}) [TransitiveModel M] (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ V ∈ laverP M, ∃ k ∈ ZFSet.omega,
    ∃ a ∈ powersetIn M ZFSet.omega, p = ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∧
      Entry M τ n a V)
    (ZFSet.prod ZFSet.omega (ZFSet.prod (laverP M)
      (ZFSet.prod ZFSet.omega (powersetIn M ZFSet.omega))))

private theorem definable_tag :
    DefinablePred M fun ρ ↦ ρ 4 = ZFSet.pair (ρ 3) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) := by
  have hd : DefinablePred M (fun ρ ↦ ∃ y ∈ M, y = ZFSet.pair (ρ 1) (ρ 0) ∧
      ∃ z ∈ M, z = ZFSet.pair (ρ 2) y ∧ ρ 4 = ZFSet.pair (ρ 3) z) :=
    DefinablePred.ex ((Delta0Pred.isPair trans nonempty 2 1 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair trans nonempty 4 1 0).and
        (Delta0Pred.isPair trans nonempty 5 0 6)).toDefinable))
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  have hy := pair_mem (hρ 1) (hρ 0)
  exact ⟨_, hy, rfl, _, pair_mem (hρ 2) hy, rfl, h⟩

/-- The decision relation belongs to the model. -/
theorem decisions_mem (hτ : τ ∈ M) : decisions M τ ∈ M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB := powersetIn_mem hw
  have hd : Definable1 M (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ V ∈ laverP M, ∃ k ∈ ZFSet.omega,
      ∃ a ∈ powersetIn M ZFSet.omega, p = ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∧
        Entry M τ n a V) :=
    DefinablePred.bex_const trans hw (DefinablePred.bex_const trans laverP_mem
      (DefinablePred.bex_const trans hw (DefinablePred.bex_const trans hB
        (definable_tag.and (definable_entry hτ 3 0 2)))))
  exact sep_mem_of_definable hd (prod_mem hw (prod_mem laverP_mem (prod_mem hw hB)))

/-- Membership of a tag recovers its forced graph entry. -/
theorem mem_decisions :
    ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ decisions M τ ↔
      n ∈ ZFSet.omega ∧ V ∈ laverP M ∧ k ∈ ZFSet.omega ∧ a ∈ powersetIn M ZFSet.omega ∧
        Entry M τ n a V := by
  rw [decisions, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, m, hm, W, hW, i, hi, b, hb, he, ho⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    exact ⟨hm, hW, hi, hb, ho⟩
  rintro ⟨hn, hV, hk, ha, he⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr
    ⟨hV, ZFSet.pair_mem_prod.mpr ⟨hk, ha⟩⟩⟩, n, hn, V, hV, k, hk, a, ha, rfl, he⟩

end

/-! ### A definable requirement on slalom decisions

At entries already specified by the stem, ask only that some
stronger condition decide a suitable list. This suffices for pure
decisions at the next node when the requirement holds throughout
a cone. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable property true of every condition in the generic
filter holds throughout the cone below some member of the filter. -/
theorem eventually_below {P : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q)
    (h : ∀ V ∈ G, Q V) : ∃ T ∈ G, ∀ U, P.Le U T → Q U := by
  let D (T : ZFSet.{u}) := ¬ Q T ∨ ∀ U ∈ P.P, P.Le U T → Q U
  have hD : Definable1 M D :=
    hd.not.or (DefinablePred.ball_const trans P.P_mem
      ((P.delta0_le 0 1).toDefinable.imp hd))
  obtain ⟨T, hT, he, -⟩ := hG.meets_definable_denseBelow hG.one_mem hD
    fun V hV _ ↦ by
      by_cases he : ∀ U ∈ P.P, P.Le U V → Q U
      · exact ⟨V, hV, P.le_refl _ hV, .inr he⟩
      push Not at he
      obtain ⟨U, hu, hle, hf⟩ := he
      exact ⟨U, hu, hle, .inl hf⟩
  exact ⟨T, hT, fun U hu ↦ (Or.resolve_left he (not_not.mpr (h T hT))) U hu.mem_left hu⟩

/-- Every coordinate assigned by the stem admits a refinement
deciding a list within the prescribed bounds. -/
def Refinable (M : Set ZFSet.{u}) [TransitiveModel M] (τ w U : ZFSet.{u}) : Prop :=
  ∀ u ∈ U, ((laverPoset M).Le U (laverPoset M).one ∧ IsLaverStem U u) →
    ∀ n ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ZFSet.pair n b ∈ w →
      ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ u →
        ∃ V ∈ laverP M, (laverPoset M).Le V U ∧
          ∃ a ∈ powersetIn M ZFSet.omega, a ⊆ insert k k ∧ HasInjectionIn M a b ∧ Entry M τ n a V

private theorem in_succ (a k : ℕ) :
    Delta0Pred M fun ρ ↦ ρ a ⊆ insert (ρ k) (ρ k) := by
  have hd : Delta0Pred M (fun ρ ↦ ∀ i ∈ ρ a, i = ρ k ∨ i ∈ ρ k) :=
    Delta0Pred.ball trans a ((Delta0Pred.eq nonempty 0 (k + 1)).or
      (Delta0Pred.mem nonempty 0 (k + 1)))
  exact hd.of_iff fun _ _ ↦ ⟨fun h _ hi ↦ ZFSet.mem_insert_iff.mpr (h _ hi),
    fun h _ hi ↦ ZFSet.mem_insert_iff.mp (h hi)⟩

/-- The refinement requirement is definable in the model. -/
theorem definable_refinable {τ w : ZFSet.{u}} (hτ : τ ∈ M) (hw : w ∈ M) :
    Definable1 M (Refinable M τ w) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have ht : IsLaverTree M (laverPoset M).one := mem_laverP.mp (laverPoset M).one_mem_P
  have hwid : DefinablePred M (fun ρ ↦ HasInjectionIn M (ρ 0) (ρ 3)) :=
    DefinablePred.ex (Delta0Pred.isInjection h hn 1 4 0).toDefinable
  have hentry := (in_succ (M := M) 0 2).toDefinable.and (hwid.and (definable_entry hτ 4 0 1))
  have haux := DefinablePred.bex_const h laverP_mem
    (((laverPoset M).delta0_le 0 5).toDefinable.and
      (DefinablePred.bex_const h (powersetIn_mem hω) hentry))
  exact DefinablePred.ball h 0 ((definable2_laver_le_stem ht).imp
    (DefinablePred.ball_const h hω (DefinablePred.ball_const h hω
      ((Delta0Pred.pair_mem_const h hn hw 1 0).toDefinable.imp
        (DefinablePred.ball_const h hω ((Delta0Pred.pair_mem h hn 2 0 3).toDefinable.imp
          haux))))))

end

/-! ### Bounded pure decisions from ordinary refinements

At each child there are only finitely many possibilities for the
decided list. Use the pure decision alternative on these possibilities
once ordinary refinements are available at every stronger condition. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T τ w : ZFSet.{u}}

/-- At a coordinate already in the stem, the finitely many possible lists
admit a pure decision of the prescribed width. -/
theorem decide_in_stem {S s n k : ZFSet.{u}} (hτ : τ ∈ M) (hw : w ∈ omegaFunsIn M)
    (h : ∀ U, (laverPoset M).Le U T → Refinable M τ w U)
    (hst : (laverPoset M).Le S T) (hs : IsLaverStem S s)
    (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (he : ZFSet.pair n k ∈ s) :
    ∃ V, (laverPoset M).Le V S ∧ IsLaverStem V s ∧ ∃ a ∈ powersetIn M ZFSet.omega,
      HasInjectionIn M a (apply w n) ∧
        ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ decisions M τ := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hwf := (mem_omegaFunsIn.mp hw).2
  let b := apply w n
  have hwb : ZFSet.pair n b ∈ w :=
    pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hn)
  have hb : b ∈ ZFSet.omega := apply_mem_codomain hwf hn
  have hS := (laverPoset_le_iff.mp hst).1
  let I := ↥(lists M k b)
  have : Finite I := (finite_lists (M := M) (b := b) hk).to_subtype
  let P (a : I) := Entry M τ n a.val
  have hp (a : I) : Definable1 M (P a) :=
    ((definable_entry hτ 0 1 2).spec (trans hω hn)).spec
      (trans (powersetIn_mem hω) a.property.1)
  have hd (Q) (hq : (laverPoset M).Le Q S) :
      ∃ R, (laverPoset M).Le R Q ∧ ∃ a, P a R := by
    have hQ := (laverPoset_le_iff.mp hq).1
    obtain ⟨q, hsq⟩ := hQ.2.2.2
    have hsub := hsq.subset_of_tree_subset hS.2.1 (laverPoset_le_iff.mp hq).2.2 hs
    have hnk : ZFSet.pair n k ∈ q := hsub he
    obtain ⟨R, -, hr, a, ha, hak, haw, hf⟩ := h Q (hq.trans hst)
      q hsq.1 ⟨ForcingPoset.le_one' hq.mem_left, hsq⟩ n hn b hb hwb k hk hnk
    exact ⟨R, hr, ⟨a, ha, hak, haw⟩, hf⟩
  obtain ⟨V, hv, hvs, a, hf⟩ := laver_pure_alternative hS hs P hp
    (fun _ _ _ hqp hf ↦ ForcesMem.mono hf hqp)
    (fun _ _ hp h' ↦ ForcesMem.of_dense hp fun q _ hq ↦ by
      obtain ⟨r, hr, hf⟩ := h' q hq
      exact ⟨r, hr.mem_left, hr, hf⟩) hd
  exact ⟨V, hv, hvs, a.val, a.property.1, a.property.2.2,
    mem_decisions.mpr ⟨hn, hv.mem_left, hk, a.property.1, hf⟩⟩

/-- A cone of conditions admitting refinements at their stem entries
gives pure decisions at every successor throughout the cone. -/
theorem bounded_decisions (hτ : τ ∈ M) (hw : w ∈ omegaFunsIn M)
    (h : ∀ U, (laverPoset M).Le U T → Refinable M τ w U) :
    AgreementNode.BoundedDecisions M T (powersetIn M ZFSet.omega) (decisions M τ) := by
  intro n hn
  refine ⟨_, apply_mem_codomain (mem_omegaFunsIn.mp hw).2 hn, fun U hu t ht he k hk hkt ↦ ?_⟩
  have hU := (laverPoset_le_iff.mp hu).1
  obtain ⟨hS, hs⟩ := isLaverTree_laverSubtree hU ht hkt (subset_snoc t k)
  have hsu := laverPoset_le_iff.mpr ⟨hS, hU, subtreeAt_subset⟩
  obtain ⟨V, hv, hvs, ha⟩ := decide_in_stem hτ hw h (hsu.trans hu) hs hn hk
    (mem_snoc.mpr (.inl (by rw [he])))
  exact ⟨V, hv.trans hsu, hvs, ha⟩

end

/-! ### Reading the actual slalom in a Laver extension

Actual bounds in the generic extension supply ordinary refinements
for every member of the generic filter. The same atomic truth lemma
identifies each list forced by a condition in the filter. -/

section

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

variable {τ A w : ZFSet.{u}}

/-- The decision relation reads the actual slalom. -/
theorem reads (hG : IsGeneric (laverPoset M.carrier) G)
    (hτ : τ ∈ M.carrier) (hname : IsName (laverP M.carrier) τ)
    (hval : val G τ = A) (ha : IsFunction A) :
    AgreementNode.Reads M G (powersetIn M.carrier ZFSet.omega) (decisions M.carrier τ) A := by
  intro n hn k _ _ V hv a hmem he
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have haM := trans (powersetIn_mem hω) hmem
  have hm : ZFSet.pair n a ∈ val G τ :=
    (entry_iff hG hτ hname (trans hω hn) haM).mpr
      ⟨V, hv, (mem_decisions.mp he).2.2.2.2⟩
  exact apply_eq_of_mem ha (hval ▸ hm)

/-- At coordinates in the stem of a generic condition, the slalom
value descends to the ground model and can be decided by refinement. -/
theorem refinable_of_generic (hG : IsGeneric (laverPoset M.carrier) G)
    (hτ : τ ∈ M.carrier) (hname : IsName (laverP M.carrier) τ)
    (hval : val G τ = A) (ha : IsFunction A) (hdom : dom A = ZFSet.omega)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega,
      let k := apply (val G (laverRealName M.carrier)) n
      apply A n ⊆ insert k k ∧
        HasInjectionIn (M.extend (laverPoset M.carrier) hG).carrier (apply A n) (apply w n)) :
    ∀ U ∈ G, Refinable M.carrier τ w U := by
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hf := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  intro U hU u hu hs n hn b hb hnb k hk hnk
  have hfval : apply (val G (laverRealName M.carrier)) n = k :=
    apply_eq_of_mem (isFunction_of_isFunc hf)
      ((mem_val_laverRealName hG).mpr ⟨n, hn, k, hk, rfl, U, hU, u, hu, hs.2, hnk⟩)
  have hwval := apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hw).2) hnb
  obtain ⟨hsub, hwidth⟩ := hsl n hn
  rw [hfval] at hsub
  rw [hwval] at hwidth
  have hlist : apply A n ∈ lists M.carrier k b := mem_lists hk hb hsub hwidth
  have hm := trans (powersetIn_mem hω) hlist.1
  have hp : ZFSet.pair n (apply A n) ∈ val G τ := by
    rw [hval]
    exact pair_apply_mem ha (hdom.symm ▸ hn)
  obtain ⟨W, hW, hw⟩ := (entry_iff hG hτ hname (trans hω hn) hm).mp hp
  obtain ⟨V, hV, hvu, hvw⟩ := hG.directed hU hW
  exact ⟨V, hG.subset hV, hvu, _, hlist.1, hlist.2.1, hlist.2.2, ForcesMem.mono hw hvw⟩

end

/-! ### Avoidance of slaloms after one Laver step

A slalom bounded by the Laver real and of ground-model width catches
only countably many members of a family of bounded functions with
separated coordinate classes, after reindexing by the Laver real.
The countable exception set and an injection into ω both belong to
the ground model. -/

section

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

/-- In one Laver extension, a slalom whose finite widths are bounded
by a ground-model function is eventually avoided by each reindexed
family member outside an internally countable ground-model set. -/
theorem avoid {X A w : ZFSet.{u}} (hG : IsGeneric (laverPoset M.carrier) G)
    (hX : X ∈ M.carrier) (hsub : X ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hA : A ∈ (M.extend (laverPoset M.carrier) hG).carrier)
    (ha : IsFunction A) (hdom : dom A = ZFSet.omega) (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega,
      let k := apply (val G (laverRealName M.carrier)) n
      apply A n ⊆ insert k k ∧
        HasInjectionIn (M.extend (laverPoset M.carrier) hG).carrier (apply A n) (apply w n)) :
    ∃ C ∈ M.carrier, C ⊆ X ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
        apply x (apply (val G (laverRealName M.carrier)) n) ∉ apply A n := by
  obtain ⟨τ, hτ, hname, hval⟩ := hA
  obtain ⟨T, hTG, ht⟩ := eventually_below hG
    (definable_refinable hτ (mem_omegaFunsIn.mp hw).1)
    (refinable_of_generic M hG hτ hname hval ha hdom hw hsl)
  exact AgreementNode.generic_thin M hG hTG hX hsub hbd hsep (powersetIn_mem omega_mem)
    (decisions_mem hτ) (bounded_decisions hτ hw ht)
    (fun _ hU _ hu ↦ laver_pure_fusion hU hu) (reads M hG hτ hname hval ha)

end

end TopologyByExample.Forcing.AgreementSlalom
