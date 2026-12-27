/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNode
public import TopologyByExample.Forcing.Laver.DominatingReal

/-!
# Avoidance along the generic Laver real

The trees which avoid all members of a family outside a countable exceptional set are dense. Below
such a tree in the generic filter, each remaining member of the family is avoided after a pruning,
and the length of the stem of the pruned tree bounds all places where the generic branch can hit
it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

/-! ### Reading successors of the generic Laver branch

The generic real chooses a successor at each level above the stem
of a condition in the filter. The filter contains a stronger tree
lying entirely in the subtree determined by this successor. -/

section

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

/-- In a tree from the generic filter, every coordinate at or past the
stem is witnessed by a successor whose subtree contains a condition
in the filter. -/
theorem generic_successor (hG : IsGeneric (laverPoset M.carrier) G)
    {V u n : ZFSet.{u}} (hV : V ∈ G) (hu : IsLaverStem V u)
    (hn : n ∈ ZFSet.omega) (hun : dom u ⊆ n) :
    ∃ t ∈ V, u ⊆ t ∧ dom t = n ∧
      ∃ k ∈ ZFSet.omega, apply (val G (laverRealName M.carrier)) n = k ∧ snoc t k ∈ V ∧
        ∃ W ∈ G, W ⊆ laverSubtree V (snoc t k) := by
  have hVt := mem_laverP.mp (hG.subset hV)
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hf := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  have hp := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  obtain ⟨n', _, k, hk, hnk, U, hU, s, -, hs, hsk⟩ := (mem_val_laverRealName hG).mp hp
  obtain ⟨rfl, hkf⟩ := ZFSet.pair_inj.mp hnk
  obtain ⟨W, hW, hwv, hwu⟩ := hG.directed hV hU
  have hWt := mem_laverP.mp (hG.subset hW)
  obtain ⟨r, hr⟩ := hWt.2.2.2
  have hrf := hWt.2.1 hr.1
  have hw := (laverPoset_le_iff.mp hwv).2.2
  have hur := hr.subset_of_tree_subset hVt.2.1 hw hu
  have hsr := hr.subset_of_tree_subset (mem_laverP.mp (hG.subset hU)).2.1
    (laverPoset_le_iff.mp hwu).2.2 hs
  have hkr : ZFSet.pair n k ∈ r := hsr hsk
  have hnr := mem_dom.mpr ⟨_, hkr⟩
  have hsub : n ⊆ dom r :=
    (isOrdinal_omega.mem (finSeqs_dom_mem_omega hrf)).isTransitive _ hnr
  let t := restrict r n
  have htf : t ∈ finSeqs ZFSet.omega := restrict_mem_finSeqs hrf hsub hn
  have ht : t ∈ V := hw (hWt.2.2.1 _ hr.1 _ hnr)
  have hut : u ⊆ t := by
    intro p hp
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hVt.2.1 hu.1)).1 p hp
    exact pair_mem_restrict.mpr ⟨hur hp, hun (mem_dom.mpr ⟨_, hp⟩)⟩
  have hd : dom t = n := dom_restrict_of_subset hsub
  have hvr : snoc t k ⊆ r := by
    intro p hp
    rcases mem_snoc.mp hp with rfl | hm
    · rw [hd]
      exact hkr
    exact (mem_restrict.mp hm).1
  have hvf := snoc_mem_finSeqs htf hk
  refine ⟨t, ht, hut, hd, k, hk, hkf, hw (hWt.prefix_mem hr.1 hvf hvr),
    W, hW, fun v hv ↦ ZFSet.mem_sep.mpr ⟨hw hv, ?_⟩⟩
  rcases hr.2.1 v hv with h | h
  · exact finSeqs_prefix_linear (hWt.2.1 hv) hvf hrf h hvr
  exact .inr fun _ hm ↦ h (hvr hm)

end

/-! ### Pruning to avoid all subsequent decisions

Once avoidance holds on a tail of the successors at each node,
prune below any stronger condition to make it hold at every successor
above the new stem. The property of the pruned tree is definable. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {S U B Z s t x : ZFSet.{u}}

/-- A node passes the pruning test above the stem `u` if its
last step, when taken above `u`, witnesses avoidance. -/
def Pass (M : Set ZFSet.{u}) [TransitiveModel M] (B Z S x u v : ZFSet.{u}) : Prop :=
  ∀ t ∈ S, u ⊆ t → ∀ k ∈ ZFSet.omega, v = snoc t k →
    Decides M B Z S (dom t) v x k

/-- A stronger tree which passes the test at every node above its stem. -/
def Pruned (M : Set ZFSet.{u}) [TransitiveModel M] (B Z S x V : ZFSet.{u}) : Prop :=
  ∃ u ∈ S, ((laverPoset M).Le V S ∧ IsLaverStem V u) ∧
    ∀ v ∈ V, u ⊆ v → Pass M B Z S x u v

/-- The pruning test is definable in both the stem and the node. -/
theorem definable_pass (hB : B ∈ M) (hZ : Z ∈ M) (hS : S ∈ M) (hx : x ∈ M) :
    Definable2 M (Pass M B Z S x) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ 1) ∧
      Decides M B Z S d (ρ 3) x (ρ 0)) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn 2 0).and
      (((delta0_decides hB hZ 1 2 6 0 3).spec hx).spec hS)).toDefinable
  have hd' : DefinablePred M (fun ρ ↦ Decides M B Z S (dom (ρ 1)) (ρ 3) x (ρ 0)) := by
    refine hd.of_iff fun _ hρ ↦ ⟨?_, fun he ↦ ⟨_, dom_mem (hρ 1), rfl, he⟩⟩
    rintro ⟨_, _, rfl, he⟩
    exact he
  exact DefinablePred.ball_const h hS ((Delta0Pred.subset h hn 1 0).toDefinable.imp
    (DefinablePred.ball_const h hw ((definable_snoc 1 0 3).imp hd')))

/-- The pruned conditions form a definable class below `S`. -/
theorem definable_pruned (hB : B ∈ M) (hZ : Z ∈ M) (hS : IsLaverTree M S) (hx : x ∈ M) :
    Definable1 M (Pruned M B Z S x) :=
  DefinablePred.bex_const trans hS.1 ((definable2_laver_le_stem hS).and
    (DefinablePred.ball trans 1 ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
      ((definable_pass hB hZ hS.1 hx).reindex (fun | 0 => 1 | _ => 0)))))

omit [TransitiveModel M] in
private theorem snoc_last {r k i : ZFSet.{u}} (he : snoc t k = snoc r i) :
    dom t = dom r ∧ k = i := by
  have ha : ZFSet.pair (dom t) k ∈ snoc r i := he ▸ (mem_snoc.mpr (.inl rfl))
  have hb : ZFSet.pair (dom r) i ∈ snoc t k := he.symm ▸ (mem_snoc.mpr (.inl rfl))
  rcases mem_snoc.mp ha with h | h
  · exact ZFSet.pair_inj.mp h
  rcases mem_snoc.mp hb with h' | h'
  · exact ZFSet.pair_inj.mp h'.symm
  exact (ZFSet.mem_asymm (mem_dom.mpr ⟨_, h⟩) (mem_dom.mpr ⟨_, h'⟩)).elim

/-- Every condition below `S` can be pruned once the decisions
avoid `x` at sufficiently large successors at each node of `S`
extending the stem. -/
theorem pruned_dense (hS : IsLaverTree M S) (hs : IsLaverStem S s)
    (hB : B ∈ M) (hZ : Z ∈ M) (hx : x ∈ M)
    (h : ∀ t ∈ S, s ⊆ t → Avoid M B Z S t x) (hu : (laverPoset M).Le U S) :
    ∃ V ∈ laverP M, (laverPoset M).Le V U ∧ Pruned M B Z S x V := by
  obtain ⟨hU, -, hus⟩ := laverPoset_le_iff.mp hu
  obtain ⟨u, hr⟩ := hU.2.2.2
  have hsu := hr.subset_of_tree_subset hS.2.1 hus hs
  have huM := trans hU.1 hr.1
  have hd : Definable1 M (Pass M B Z S x u) := (definable_pass hB hZ hS.1 hx).spec huM
  have hp : Pass M B Z S x u u := by
    intro t _ hut k _ he
    have hmem : ZFSet.pair (dom t) k ∈ u := he.symm ▸ mem_snoc.mpr (.inl rfl)
    exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, hut hmem⟩)).elim
  obtain ⟨V, hv, hvu, hall⟩ := laver_prune hU hr hd hp fun t ht hut _ N hN ↦ by
    obtain ⟨d, hd, he⟩ := h t (hus ht) (fun _ hm ↦ hut (hsu hm))
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hd
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨k, hk, hnk, hkt⟩ := hr.2.2 _ ht hut _ (zfNat_mem_omega (max i j))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hl := zfNat_mem_iff.mp hnk
    have hk := zfNat_mem_omega.{u} k
    have hdec := he _ hk (zfNat_subset_iff.mpr (by omega)) _ (hus hkt) rfl
    refine ⟨_, hk, zfNat_mem_iff.mpr (by omega), hkt, ?_⟩
    intro r _ _ l _ eq
    obtain ⟨he, rfl⟩ := snoc_last eq
    rw [← he]
    exact hdec
  exact ⟨V, hv.mem_left, hv, u, hus hr.1, ⟨hv.trans hu, hvu⟩, hall⟩

end

/-! ### Meeting the fusion conditions in a generic filter

A single countable exceptional set for all nodes is a definable
requirement. Applying fusion below any stronger condition makes that
requirement dense. -/

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {X T B Z : ZFSet.{u}}

/-- A tree below `T` witnessing simultaneous avoidance at all nodes
extending its stem outside one countable set of exceptions. -/
def AllGood (M : Set ZFSet.{u}) [TransitiveModel M] (X T B Z S : ZFSet.{u}) : Prop :=
  ∃ s ∈ T, ((laverPoset M).Le S T ∧ IsLaverStem S s) ∧
    ∃ C ∈ powersetIn M X, IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → Avoid M B Z S t x

/-- Definability of the property obtained by fusion. -/
theorem definable_allGood (hX : X ∈ M) (hT : IsLaverTree M T) (hB : B ∈ M) (hZ : Z ∈ M) :
    Definable1 M (AllGood M X T B Z) :=
  DefinablePred.bex_const trans hT.1 ((definable2_laver_le_stem hT).and
    (DefinablePred.bex_const trans (powersetIn_mem hX)
      ((definable1_isCountableIn (M := M)).and (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 1).not.toDefinable.imp (DefinablePred.ball trans 3
          ((Delta0Pred.subset trans nonempty 3 0).toDefinable.imp
            (definable_avoid hB hZ 4 0 1))))))))

/-- The pure fusion principle at every tree of the model. -/
def PureFusion (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ U, IsLaverTree M U → ∀ u, IsLaverStem U u →
    ∀ P : ZFSet.{u} → Prop, Definable1 M P →
      (∀ W, (laverPoset M).Le W U → ∀ t, IsLaverStem W t →
        ∃ V, (laverPoset M).Le V W ∧ IsLaverStem V t ∧ P V) →
      ∃ S, (laverPoset M).Le S U ∧ IsLaverStem S u ∧
        ∀ t ∈ S, u ⊆ t → ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ P V ∧
          laverSubtree S t ⊆ V

/-- At a fixed level, pure decisions on the children have a common
finite width, uniformly over all stronger conditions with stems at
that level. -/
def BoundedDecisions (M : Set ZFSet.{u}) [TransitiveModel M] (T B Z : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ U, (laverPoset M).Le U T →
    ∀ t, IsLaverStem U t → dom t = n → ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧
          ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z

/-- A generic filter containing the original tree also contains a
stronger tree with simultaneous avoidance outside an internally
countable exceptional set. -/
theorem generic_conditions {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G)
    (hTG : T ∈ G) (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hB : B ∈ M) (hZ : Z ∈ M) (h : BoundedDecisions M T B Z) (hFuse : PureFusion M) :
    ∃ S ∈ G, (laverPoset M).Le S T ∧ ∃ s, IsLaverStem S s ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
          ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ S →
            ∃ V ∈ laverP M, laverSubtree S (snoc t k) ⊆ V ∧ ∃ a ∈ B,
              ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a := by
  have hT := mem_laverP.mp (hG.subset hTG)
  obtain ⟨S, hS, ⟨s, _, ⟨_, hs⟩, C, hc, hcnt, he⟩, hst⟩ :=
    hG.meets_definable_denseBelow hTG (definable_allGood hX hT hB hZ)
      fun U hU hut ↦ by
        have hu := mem_laverP.mp hU
        obtain ⟨u, hsu⟩ := hu.2.2.2
        have hd : BoundedDecisions M U B Z := by
          intro n hn
          obtain ⟨b, hb, hw⟩ := h n hn
          exact ⟨b, hb, fun W hW ↦ hw W (hW.trans hut)⟩
        obtain ⟨V, hv, hvs, C, hc, hcx, hcnt, he⟩ :=
          all_nodes hX hsub hbd hsep hu hsu hB hZ hd (hFuse U hu u hsu)
        exact ⟨V, hv.mem_left, hv, u, (laverPoset_le_iff.mp hut).2.2 hsu.1,
          ⟨hv.trans hut, hvs⟩, C, (mem_powersetIn hX).mpr ⟨hc, hcx⟩, hcnt,
          fun x hx hn t ht hut ↦ (avoid_iff (hsub hx)).mpr (he x hx hn t ht hut)⟩
  obtain ⟨hc, hcx⟩ := (mem_powersetIn hX).mp hc
  exact ⟨S, hS, hst, s, hs, C, hc, hcx, hcnt,
    fun x hx hn t ht hut ↦ (avoid_iff (hsub hx)).mp (he x hx hn t ht hut)⟩

end

/-! ### Avoidance along the generic Laver real

Use one generic tree for all members outside the common exception
set. For each such member separately, meet the dense set of prunings
which avoid its graph. The stem length of that pruning bounds all
possible hits on the generic branch. -/

section

variable (M : CTM.{u}) {G : Set ZFSet.{u}}

variable {X S T B Z A C s : ZFSet.{u}}

/-- Whenever a condition in the filter decides a list at the actual
successor index of the generic branch, the slalom takes that value. -/
def Reads (G : Set ZFSet.{u}) (B Z A : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, apply (val G (laverRealName M.carrier)) n = k →
    ∀ V ∈ G, ∀ a ∈ B, ZFSet.pair n (ZFSet.pair V (ZFSet.pair k a)) ∈ Z → apply A n = a

/-- A tree in the filter witnessing the conclusion of fusion yields
eventual avoidance along the generic real for every nonexceptional
member of the family. -/
theorem generic_avoidance (hG : IsGeneric (laverPoset M.carrier) G)
    (hSG : S ∈ G) (hs : IsLaverStem S s) (hB : B ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hsub : X ⊆ omegaFunsIn M.carrier)
    (havoid : ∀ x ∈ X, x ∉ C → ∀ t ∈ S, s ⊆ t → ∃ N ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ S →
        ∃ V ∈ laverP M.carrier, laverSubtree S (snoc t k) ⊆ V ∧ ∃ a ∈ B,
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a)
    (hcompat : Reads M G B Z A) :
    ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
      apply x (apply (val G (laverRealName M.carrier)) n) ∉ apply A n := by
  intro x hx hxc
  have hS := mem_laverP.mp (hG.subset hSG)
  obtain ⟨hxm, hxf⟩ := mem_omegaFunsIn.mp (hsub hx)
  have ha (t) (ht : t ∈ S) (hst : s ⊆ t) : Avoid M.carrier B Z S t x :=
    (avoid_iff (hsub hx)).mpr (havoid x hx hxc t ht hst)
  obtain ⟨V, hV, ⟨u, _, ⟨_, hu⟩, hp⟩, hvs⟩ := hG.meets_definable_denseBelow hSG
    (definable_pruned hB hZ hS hxm) fun _ _ h ↦ pruned_dense hS hs hB hZ hxm ha h
  have ht := (laverPoset_le_iff.mp hvs).1
  have hv := (laverPoset_le_iff.mp hvs).2.2
  refine ⟨dom u, finSeqs_dom_mem_omega (ht.2.1 hu.1), fun n hn hun ↦ ?_⟩
  obtain ⟨t, htv, hut, rfl, k, hk, hkf, hkv, W, hw, hwv⟩ :=
    generic_successor M hG hV hu hn hun
  obtain ⟨U, hU, hsu, a, ha, hd, hi⟩ := hp _ hkv
    (fun _ h ↦ subset_snoc t k (hut h)) t (hv htv) hut k hk rfl
  have hwu : W ⊆ U := by
    intro v hvw
    obtain ⟨hvv, hc⟩ := ZFSet.mem_sep.mp (hwv hvw)
    exact hsu (ZFSet.mem_sep.mpr ⟨hv hvv, hc⟩)
  have hug := hG.upward hw hU
    (laverPoset_le_iff.mpr ⟨mem_laverP.mp (hG.subset hw), mem_laverP.mp hU, hwu⟩)
  rw [hcompat _ hn k hk hkf U hug a ha hd, hkf]
  exact hi _ (apply_mem_codomain hxf hk) (pair_apply_mem (isFunction_of_isFunc hxf)
    ((dom_eq_of_isFunc hxf).symm ▸ hk))

/-- A bounded decision relation below a tree in the filter gives a
single ground-model countable set outside which all members miss the
slalom eventually along the generic Laver real. -/
theorem generic_thin (hG : IsGeneric (laverPoset M.carrier) G)
    (hTG : T ∈ G) (hX : X ∈ M.carrier) (hsub : X ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hB : B ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (h : BoundedDecisions M.carrier T B Z) (hFuse : PureFusion M.carrier)
    (hcompat : Reads M G B Z A) :
    ∃ C ∈ M.carrier, C ⊆ X ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
        apply x (apply (val G (laverRealName M.carrier)) n) ∉ apply A n := by
  obtain ⟨S, hS, -, s, hs, C, hc, hcx, hcnt, ha⟩ :=
    generic_conditions hG hTG hX hsub hbd hsep hB hZ h hFuse
  exact ⟨C, hc, hcx, hcnt, generic_avoidance M hG hS hs hB hZ hsub ha hcompat⟩

end

end TopologyByExample.Forcing.AgreementNode
