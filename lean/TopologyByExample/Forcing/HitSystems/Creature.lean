/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Proper
public import TopologyByExample.Forcing.HitSystems.FullTests
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Full systems and the poset of trees with big sets of labels

The poset of trees with big sets of labels keeps full systems. Let a family of finite sets be given
which has late members below all conditions. For a condition and a late level `l` of the fusion
there is a step at `l` such that the nodes of some level put members into the family which pass a
given test. Their unions have all late points as limits. So for a late point and a neighbourhood
there is, for each late `l`, a step at `l` all of whose nodes of some level put a member contained
in the neighbourhood into the family. The points can be taken in a countable submodel, and the
fusion treats a sequence of neighbourhoods which contains one inside each neighbourhood of a late
point.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit
open ProperIteration SubOstaszewski

namespace Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y Z A E W p a : ZFSet.{u}} {i : Bool}

/-- All nodes of some level of `q` put a subset of `G` into the family. -/
private def Covers (A E q G : ZFSet.{u}) : Prop :=
  ∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ q, dom v = L → ∃ F ∈ A, F ⊆ G ∧ ZFSet.pair (subtreeAt q v) F ∈ E

/-- All nodes of some level of `q` put a set near a point into the family. -/
@[expose] def PutsNear (Z A E q x m : ZFSet.{u}) : Prop :=
  ∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ q, dom v = L →
    ∃ F ∈ A, Near Z x m F ∧ ZFSet.pair (subtreeAt q v) F ∈ E

private theorem definable_covers (hA : A ∈ V) (hE : E ∈ V) : Definable2 V (Covers A E) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  unfold Covers
  zfdef
  exact .subtreeAt (.var _) (.var _)

theorem definable_puts (hZ : Z ∈ V) (hA : A ∈ V) (hE : E ∈ V) :
    Definable3 V (PutsNear Z A E) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hn := definable_near hZ
  unfold PutsNear
  zfdef [hn]
  exact .subtreeAt (.var _) (.var _)

/-- After the point `γ`, there are steps at all late levels which put sets near a given point into
the family. -/
@[expose] def LevelHits (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V]
    (T Y Z A E γ p a n : ZFSet.{u}) : Prop :=
  ∃ l₀ ∈ ZFSet.omega.{u}, ∀ l ∈ ZFSet.omega.{u}, l₀ ⊆ l → ∀ x ∈ aleph1In V, γ ∈ x →
    ∀ m ∈ ZFSet.omega.{u}, ∃ q ∈ D.conds V T Y, D.StepOn V T Y p a n l q ∧ PutsNear Z A E q x m

/-- There is a point after which steps at all late levels put sets near given points into the
family. -/
private theorem IsCond.exists_level (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z)
    (hf : IsFullIn V Z) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hAi : IsKind V i A)
    (hE : SubOstaszewski.IsFamily (D.poset hMV hT hY) A E)
    (hl : FarFam V Z i (D.poset hMV hT hY) A E)
    (haV : a ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite) (n : ℕ) :
    ∃ γ ∈ aleph1In V, LevelHits D V T Y Z A E γ p a (zfNat n) := by
  have hCV := D.conds_mem hMV hT hY
  have hEV := hE.mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hsh := definable_shuns (i := i) hZ
  have hc := definable_covers hA hEV
  obtain ⟨W, hWs, hWV, hWi, hAW⟩ := hAi.exists_superset hAs
  obtain ⟨l₀, h⟩ := hp.exists_step_decide hv hMV hT hY hpV haV ha haf n
  have hst : Definable2 V fun l q ↦ D.StepOn V T Y p a (zfNat n) l q :=
    (((definable_stepOn (D := D) hMV hT hY).spec hpV).spec haV).spec (zfNat_mem n)
  obtain ⟨γ, hγ, hb⟩ := hf.exists_bound_levels hs hZ (i := i) (W := W) (l₀ := l₀)
    (R := fun l G ↦ G ⊆ W ∧ ∃ q ∈ D.conds V T Y, D.StepOn V T Y p a (zfNat n) l q ∧ Covers A E q G)
    (by zfdef [hst, hc]) hWi (fun _ _ h ↦ h.1) fun l hl' t ht ↦ by
      have htV := trans tests_mem ht
      let 𝒟 := ZFSet.sep (fun r ↦ ∃ F ∈ A, Shuns V Z i t F ∧ ZFSet.pair r F ∈ E) (D.conds V T Y)
      have h𝒟 : D.OpenDense V T Y 𝒟 := by
        refine ⟨sep_mem_of_definable (by zfdef [hsh]) hCV,
          fun q hq ↦ ((mem_conds_of_valid hMV hv).mp (ZFSet.mem_sep.mp hq).1).2,
          fun q hq r hr hrc hrq ↦ ?_, fun r hr hrc ↦ ?_⟩
        · obtain ⟨hqC, F, hF, hFt, hqF⟩ := ZFSet.mem_sep.mp hq
          have hrC := (mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩
          exact ZFSet.mem_sep.mpr ⟨hrC, F, hF, hFt,
            hE.down hqF ((poset_le hMV hT hY).mpr ⟨hrC, hqC, hrq⟩)⟩
        · obtain ⟨s, hsC, hsr, h'⟩ := hl r ((mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩) t ht
          exact ⟨s, ZFSet.mem_sep.mpr ⟨hsC, h'⟩, ((poset_le hMV hT hY).mp hsr).2.2⟩
      obtain ⟨q, hqV, hq, L, -, hL⟩ := h l hl' 𝒟 h𝒟
      have hqs := hq.cond.tree
      have hL' (v) (hv' : v ∈ q) (hvL : lh v = L) := (ZFSet.mem_sep.mp (hL v hv' hvL)).2
      choose! F hFA hFt hFE using hL'
      have hfin : {v | v ∈ q ∧ lh v = L}.Finite :=
        (D.finite_level L).subset fun v hv' ↦ ⟨hqs.sub hv'.1, hv'.2⟩
      let G := ZFSet.sep (fun x ↦ ∃ v ∈ q, lh v = L ∧ x ∈ F v) (aleph1In V)
      have hFG {v} (hv' : v ∈ q) (hvL : lh v = L) : F v ⊆ G := fun x hx ↦
        ZFSet.mem_sep.mpr ⟨(mem_finSets.mp (hAs (hFA v hv' hvL))).1 hx, v, hv', hvL, hx⟩
      refine ⟨G, mem_finSets.mpr ⟨ZFSet.sep_subset, ?_⟩, ⟨fun x hx ↦ ?_, q,
        (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq.cond⟩, (stepOn_iff hv hMV hp.tree).mpr ⟨hqV, hq⟩,
        _, zfNat_mem_omega L, fun v hv' hvL ↦ ?_⟩, shuns_of_forall fun x hx ↦ ?_⟩
      · refine (hfin.biUnion fun v hv' ↦
          (mem_finSets.mp (hAs (hFA v hv'.1 hv'.2))).2).subset fun x hx ↦ ?_
        obtain ⟨-, v, hv', hvL, hx⟩ := ZFSet.mem_sep.mp hx
        exact Set.mem_biUnion (x := v) ⟨hv', hvL⟩ hx
      · obtain ⟨-, v, hv', hvL, hx⟩ := ZFSet.mem_sep.mp hx
        exact hAW _ (hFA v hv' hvL) hx
      · replace hvL : lh v = L := zfNat_injective ((dom_eq (hqs.seq hv')).symm.trans hvL)
        exact ⟨F v, hFA v hv' hvL, hFG hv' hvL, hFE v hv' hvL⟩
      · obtain ⟨-, v, hv', hvL, hx⟩ := ZFSet.mem_sep.mp hx
        exact ⟨F v, hx, hFt v hv' hvL⟩
  refine ⟨γ, hγ, _, zfNat_mem_omega l₀, fun l hl hll x hx hγx m hm ↦ ?_⟩
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨G, -, ⟨-, q, hq, hst, L, hL, hc⟩, hG⟩ :=
    hb l (zfNat_subset_iff.mp hll) x hx hγx m hm
  refine ⟨q, hq, hst, L, hL, fun v hv hvL ↦ ?_⟩
  obtain ⟨F, hF, hFG, h⟩ := hc v hv hvL
  exact ⟨F, hF, fun y hy ↦ hG y (hFG hy), h⟩

/-- Settle a family using steps on all sufficiently late levels. -/
theorem exists_settled_of_levels (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hZ : Z ∈ V) (hs : IsDenseSystemIn V Z) (hA : A ∈ V) (hAs : A ⊆ finSets V)
    (hE : SubOstaszewski.IsFamily (D.poset hMV hT hY) A E) (hpC : p ∈ D.conds V T Y)
    (hlevel : ∀ r ∈ V, D.IsCond T Y r → ∀ a ∈ V, a ⊆ aleph1In M → {z | z ∈ a}.Finite →
      ∀ j : ℕ, ∃ γ ∈ aleph1In V, LevelHits D V T Y Z A E γ r a (zfNat j)) :
    ∃ q, (D.poset hMV hT hY).Le q p ∧ ∃ β ∈ aleph1In V,
      SettledFam Z (D.poset hMV hT hY) A E q β := by
  have hCV := D.conds_mem hMV hT hY
  have hpV := trans hCV hpC
  have hEV := hE.mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1V := aleph1In_mem (M := V)
  have hp := ((mem_conds_of_valid hMV hv).mp hpC).2
  have hI := hMV (aleph1In_mem (M := M))
  have hB := powersetIn_mem hI
  have hpu := definable_puts hZ hA hEV
  have hnb : Definable3 V (Nb Z) := ((delta0_nb 3 0 1 2).toDefinable3 (M := V) [Z]
    (by simp [hZ])).of_iff fun _ _ ↦ Iff.rfl
  let C := ZFSet.prod (aleph1In V) ZFSet.omega.{u}
  have hC : C ∈ V := prod_mem h1V hω
  let Γ := ZFSet.pairSep (fun c y ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ q ∈ D.conds V T Y,
    y = ZFSet.pair l q ∧ ∃ x ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u}, c = ZFSet.pair x m ∧
      PutsNear Z A E q x m) C (ZFSet.prod ZFSet.omega (D.conds V T Y))
  have hΓ : Γ ∈ V := pairSep_mem (by zfdef [hpu]) hC (prod_mem hω hCV)
  obtain ⟨π, hπV, hπ⟩ := exists_fusion_param (D := D) hv hMV hT hY hC hΓ
  have hst := definable_stepOn (D := D) hMV hT hY
  obtain ⟨B, hBV, hcB⟩ := code_sections (V := V)
    (domains := [D.conds V T Y, powersetIn V (aleph1In M), ZFSet.omega]) h1V
    (by simp [hCV, hB, hω]) (R := fun ν ↦ LevelHits D V T Y Z A E (ν 0) (ν 1) (ν 2) (ν 3)) (by
      unfold LevelHits
      zfdef [hpu]
      exact (hst.reindex fun | 0 => 6 | 1 => 7 | 2 => 8 | 3 => 3 | _ => 0).of_iff
        fun _ _ ↦ Iff.rfl)
  obtain ⟨θ, K, hm, hK⟩ := exists_model (V := V) (xs := [π, Z, B, p])
    (by simp [hπV, hZ, hBV, hpV])
  have hpK := hK p (by simp)
  have hZK := hK Z (by simp)
  obtain ⟨e, he, x, m, hxm, hei, β, hβ, hcl⟩ := hs.exists_list hZ hm.height_mem
  let 𝒞 := ZFSet.pairSep (fun j c ↦ ∃ y ∈ aleph1In V, ∃ k ∈ ZFSet.omega.{u},
    ∃ y' ∈ aleph1In V, ∃ k' ∈ ZFSet.omega.{u}, c = ZFSet.pair y k ∧
      ZFSet.pair j (ZFSet.pair y' k') ∈ e ∧ ∀ z ∈ aleph1In V, Nb Z y k z → Nb Z y' k' z)
    ZFSet.omega C
  have h𝒞 : 𝒞 ∈ V := pairSep_mem (by zfdef [hnb]) hω hC
  obtain ⟨q, hqV, hq, 𝒯, ℓ, h⟩ := hπ θ K hm (hK π (by simp)) 𝒞 h𝒞 p hpK hp
    fun j r hrK hr a haK ha haf ↦ by
      have hrV := hm.trans hrK
      have haV := hm.trans haK
      have hjK : zfNat.{u} j ∈ K := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
        hm.elem.2.2 ⟨_, hpK⟩ (zfNat_mem_omega j)
      obtain ⟨γ, hγK, hγ⟩ := hm.pick (hcB θ K hm (hK B (by simp)) [r, a, zfNat j]
        (.cons ⟨hrK, (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr⟩⟩
          (.cons ⟨haK, (mem_powersetIn hI).mpr ⟨haV, ha⟩⟩
            (.cons ⟨hjK, zfNat_mem_omega j⟩ .nil)))) (by
          obtain ⟨γ, hγ, h⟩ := hlevel r hrV hr a haV ha haf j
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, l₀, hl₀, h⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨l₀, rfl⟩ := mem_omega_iff.mp hl₀
      obtain ⟨y, hyK, hy, hγy, k, hk, hyk⟩ := hs.exists_target hm hZK hγK hγ1 (hxm j).1
        (hxm j).2 (zfNat_mem_omega (m j))
      have hkK : k ∈ K := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
        hm.elem.2.2 ⟨_, hpK⟩ hk
      have hcC : ZFSet.pair y k ∈ C := ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩
      refine ⟨_, hm.pair hyK hkK, hcC, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _, hcC, rfl,
        y, hy, k, hk, x j, (hxm j).1, _, zfNat_mem_omega (m j), rfl, (hei j _).mpr rfl,
        fun z _ ↦ hyk z⟩, l₀, fun l hl ↦ ?_⟩
      obtain ⟨q, hqC, hst, hpq⟩ := h _ (zfNat_mem_omega l) (zfNat_subset_iff.mpr hl) y hy hγy k hk
      obtain ⟨hqV, hst⟩ := (stepOn_iff hv hMV hr.tree).mp hst
      exact ⟨q, hqV, hst, ZFSet.mem_pairSep.mpr ⟨_, hcC, _,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, hqC⟩, rfl, _, zfNat_mem_omega l, q, hqC, rfl,
        y, hy, k, hk, rfl, hpq⟩⟩
  have hqC := (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩
  refine ⟨q, (poset_le hMV hT hY).mpr ⟨hqC, hpC, h.zero ▸ h.sub 0⟩, β, hβ,
    fun b hb hβb n hn s hsC hsq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl b hb hβb n hn
  obtain ⟨c, hjc, hcΓ⟩ := h.req j
  obtain ⟨_, -, _, -, he1, y, hy, k, hk, y', -, k', -, hcy, hje, hyy⟩ := ZFSet.mem_pairSep.mp hjc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hei j _).mp hje)
  obtain ⟨_, -, _, -, he2, l, -, r, hr, he3, y₁, -, k₁, -, hcy', L, hL', hput⟩ :=
    ZFSet.mem_pairSep.mp hcΓ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he3
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hcy.symm.trans hcy')
  obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL'
  obtain ⟨-, -, hsq⟩ := (poset_le hMV hT hY).mp hsq
  obtain ⟨hsV, hsc⟩ := (mem_conds_of_valid hMV hv).mp hsC
  obtain ⟨v, hvs, -, hvl⟩ := hsc.tree.exists_above hsc.ne (n := L) (by rw [lh_empty]; omega)
  have hvr := h.sub (j + 1) (hsq hvs)
  obtain ⟨F, hF, hFy, hFE⟩ := hput v hvr (by rw [dom_eq (hsc.tree.seq hvs), hvl])
  have hcC := (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hsV (trans hsV hvs),
    hsc.isCond_cone hvs⟩
  refine ⟨subtreeAt s v, hcC, (poset_le hMV hT hY).mpr ⟨hcC, hsC, subtreeAt_subset⟩, F, hF,
    fun z hz ↦ hj z (hyy z ((mem_finSets.mp (hAs hF)).1 hz) (hFy z hz)), ?_⟩
  refine hE.down hFE ((poset_le hMV hT hY).mpr ⟨hcC, (ZFSet.pair_mem_prod.mp (hE.sub hFE)).1,
    fun y hy ↦ ?_⟩)
  obtain ⟨hy, hyv⟩ := mem_subtreeAt.mp hy
  exact mem_subtreeAt.mpr ⟨h.sub _ (hsq hy), hyv⟩

/-- Families with late members below all conditions can be settled. -/
private theorem exists_settled (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hZ : Z ∈ V)
    (hs : IsDenseSystemIn V Z) (hf : IsFullIn V Z) (hA : A ∈ V) (hAs : A ⊆ finSets V)
    (hAi : IsKind V i A) (hE : SubOstaszewski.IsFamily (D.poset hMV hT hY) A E)
    (hl : FarFam V Z i (D.poset hMV hT hY) A E) (hpC : p ∈ D.conds V T Y) :
    ∃ q, (D.poset hMV hT hY).Le q p ∧ ∃ β ∈ aleph1In V,
      SettledFam Z (D.poset hMV hT hY) A E q β := by
  have hEV := hE.mem
  have hpV := trans (D.conds_mem hMV hT hY) hpC
  by_cases hv : D.Valid V
  swap
  · -- The poset is trivial.
    have hu {q : ZFSet.{u}} (hq : q ∈ D.conds V T Y) : q = p :=
      (eq_full_of_not_valid hMV hv hq).trans (eq_full_of_not_valid hMV hv hpC).symm
    obtain ⟨W, -, -, hWi, hAW⟩ := hAi.exists_superset hAs
    obtain ⟨β, hβ, hb⟩ := hf.exists_bound_tests hs (i := i)
      (P := fun F ↦ F ∈ A ∧ ZFSet.pair p F ∈ E) (by zfdef)
      (fun hi ↦ ⟨W, hWi hi, fun F _ hF ↦ hAW F hF.1⟩) fun t ht ↦ by
        obtain ⟨s, hsC, -, F, hF, hFt, h⟩ := hl p hpC t ht
        exact ⟨F, hAs hF, ⟨hF, hu hsC ▸ h⟩, hFt⟩
    refine ⟨p, .refl hpC, β, hβ, fun x hx hβx n hn r hr hrp ↦ ?_⟩
    obtain ⟨F, -, ⟨hF, h⟩, hFx⟩ := hb x hx hβx n hn
    exact ⟨r, hr, .refl hr, F, hF, hFx, (hu hr).symm ▸ h⟩
  exact exists_settled_of_levels hv hMV hT hY hZ hs hA hAs hE hpC fun _ hrV hr _ haV ha haf j ↦
    hr.exists_level hv hMV hT hY hrV hZ hs hf hA hAs hAi hE hl haV ha haf j

/-- **The poset of trees with big sets of labels keeps full systems.** -/
theorem poset_isFullIn (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier) (hZ : Z ∈ N.carrier) (hs : IsDenseSystemIn N.carrier Z)
    (hf : IsFullIn N.carrier Z) {H : Set ZFSet.{u}} (hH : IsGeneric (D.poset hMN hT hY) H) :
    IsFullIn (N.extend _ hH).carrier Z :=
  isFullIn_extend_of_tests hH (proper_preserves_aleph1 N _ (poset_isProper hMN hT hY) hH) hZ
    fun _ _ hA hAs hAi _ hE hl _ hp ↦ exists_settled hMN hT hY hZ hs hf hA hAs hAi hE hl hp

end Params

end TopologyByExample.Forcing.CreatureQSet
