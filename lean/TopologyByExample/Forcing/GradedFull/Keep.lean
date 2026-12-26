/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.OneStep
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Iterations keep systems which guess graded families

A system of neighbourhoods guesses graded families if there are many countable elementary
submodels `N` such that for each set of graded finite sets in `N` which meets all rows, and each
neighbourhood of a point outside `N`, some member of the set in `N` lies in the neighbourhood and
has a row almost containing the row at the height of `N`. Such a system is full. Countable support
iterations of proper posets keep it full, if the iterands have guarded generic conditions for the
submodels which contain hits for all neighbourhoods of all late points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionForcing PartitionTight
open LaverHitting.Successor (stage)

/-- Each set of graded finite sets in `N` which meets all rows has members in `N` in all
neighbourhoods of points outside `N`. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (T B N : ZFSet.{u}) : Prop :=
  ∀ Z ∈ N, Meets (graded V) (rows V) (rel V T) Z → ∀ k ∈ ZFSet.omega.{u}, ∀ a ∈ aleph1In V,
    a ∉ N → ∀ n ∈ ZFSet.omega.{u}, ∃ x i z E, Tup x i z E ∈ Z ∧ Tup x i z E ∈ N ∧ k ⊆ x ∧
      Below B (Model.height V N) (insert x x) i z ∧ Near T a n E

/-- Every finite list of parameters belongs to a good submodel. -/
def Guesses (V : Set ZFSet.{u}) [TransitiveModel V] (T B : ZFSet.{u}) : Prop :=
  ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) → ∃ θ N, Model V θ N ∧ (∀ x ∈ l, x ∈ N) ∧ Good V T B N

section Families

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T B Y θ N : ZFSet.{u}}

/-- The graded sets given by a family of finite sets. -/
noncomputable def ofFamily (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ E ∈ Y, IsTup V u x ∅ ∅ E) (graded V)

private theorem params_mem (hm : Model V θ N) (hY : Y ∈ N) : ZFSet.omega ∈ N ∧ finSets V ∈ N ∧
    ZFSet.prod ZFSet.omega (finSets V) ∈ N ∧
    ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (finSets V)) ∈ N ∧ graded V ∈ N := by
  have hω := hm.omega_mem hY
  have h1 := hm.aleph1 hY
  have hE : finSets V ∈ N := TreePoset.model_finSubsets_mem hm h1
  have h2 := ProperIteration.prod_mem_submodel hm hω hE
  have h3 := ProperIteration.prod_mem_submodel hm h1 h2
  exact ⟨hω, hE, h2, h3, ProperIteration.prod_mem_submodel hm hω h3⟩

theorem ofFamily_mem (hm : Model V θ N) (hY : Y ∈ N) : ofFamily V Y ∈ N := by
  obtain ⟨hω, hE, h2, h3, h4⟩ := params_mem hm hY
  have hne : ∃ a, a ∈ N := ⟨Y, hY⟩
  have h0 : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
  unfold ofFamily IsTup
  exact sep_mem_model hm h4 (by bdef hne)

theorem mem_ofFamily {x i z E : ZFSet.{u}} (h : Tup x i z E ∈ ofFamily V Y) : E ∈ Y := by
  obtain ⟨-, x', -, E', hE', he⟩ := ZFSet.mem_sep.mp h
  exact (tup_inj.mp he.eq).2.2.2 ▸ hE'

theorem ofFamily_meets (hY : Y ⊆ finSets V) (hu : Unbdd V T Y) :
    Meets (graded V) (rows V) (rel V T) (ofFamily V Y) := by
  refine ⟨ZFSet.sep_subset, fun mc hmc ↦ ?_⟩
  obtain ⟨m, hm, c, hc, rfl⟩ := ZFSet.mem_prod.mp hmc
  obtain ⟨E, hE, hcE⟩ := hu c hc
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_alephNatIn 1 ZFSet.omega_zero
  have hu' : Tup m ∅ ∅ E ∈ graded V := mem_graded.mpr ⟨hm, h0, ZFSet.omega_zero, hY hE⟩
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hu', m, hm, E, hE, isTup h0 ZFSet.omega_zero (hY hE)⟩,
    pair_mem_rel.mpr ⟨⟨hm, hc⟩, hu', fun _ h ↦ h, hcE⟩⟩

/-- A system which guesses graded families is full. -/
theorem Guesses.isFullIn (h : Guesses V T B) : IsFullIn V T := by
  intro Y hY hYs _ hu
  obtain ⟨θ, N, hm, hN, hg⟩ := h [Y] (by simpa using hY)
  have hYN := hN Y (by simp)
  refine ⟨_, hm.height_mem, fun a ha hδa n hn ↦ ?_⟩
  obtain ⟨x, i, z, E, hE, -, -, -, hn⟩ := hg _ (ofFamily_mem hm hYN) (ofFamily_meets hYs hu) ∅
    ZFSet.omega_zero a ha (fun h ↦ ZFSet.mem_asymm hδa (ZFSet.mem_inter.mpr ⟨h, ha⟩)) n hn
  exact ⟨E, mem_ofFamily hE, hn⟩

/-- The hits for the list `L` belong to all neighbourhoods of all late points. -/
def ListFor (V : Set ZFSet.{u}) [TransitiveModel V] (T B N L : ZFSet.{u}) : Prop :=
  ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u},
    ∀ x i z E, ZFSet.pair n' (Tup x i z E) ∈ hitSet V T B N (Model.height V N) L → Near T a n E

/-- For a good submodel a single sequence of hits serves for all late points. -/
theorem Good.exists_list (h : Good V T B N) (hm : Model V θ N) (hT : T ∈ V)
    (hTd : IsDenseSystemIn V T) : ∃ L ∈ V,
      Hits (graded V) (rows V) (rel V T) (hitSet V T B N (Model.height V N) L) N ∧
      ListFor V T B N L := by
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := hTd.exists_list hT hm.height_mem
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  let L := ZFSet.pairSep (fun n y ↦ ∃ a ∈ ZFSet.prod (aleph1In V) ZFSet.omega, y = ZFSet.pair ∅ a ∧
    ZFSet.pair n a ∈ e) ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod (aleph1In V) ZFSet.omega))
  have hp := prod_mem h1 hω
  have hL : L ∈ V := pairSep_mem (by zfdef) hω (prod_mem hω hp)
  have hLi {j : ℕ} {k a n : ZFSet.{u}} :
      ZFSet.pair (zfNat j) (ZFSet.pair k (ZFSet.pair a n)) ∈ L ↔
        k = ∅ ∧ a = x j ∧ n = zfNat (m j) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, h2, a', -, h3, h4⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      exact ⟨rfl, ZFSet.pair_inj.mp ((hxe j _).mp h4)⟩
    · rintro ⟨rfl, rfl, rfl⟩
      have := ZFSet.pair_mem_prod.mpr ⟨(hx j).1, zfNat_mem_omega (m j)⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, this⟩, rfl, _, this, rfl, (hxe j _).mpr rfl⟩
  refine ⟨L, hL, fun Z hZ hZm j hj ↦ ?_, β, hβ, fun a ha hβa n hn ↦ ?_⟩
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨y, i, z, E, hE, hEN, -, hb, hn⟩ := h Z hZ hZm ∅ ZFSet.omega_zero (x j) (hx j).1
      (fun h ↦ (hx j).2 (ZFSet.mem_inter.mpr ⟨h, (hx j).1⟩)) _ (zfNat_mem_omega (m j))
    exact ⟨_, hE, pair_mem_hitSet.mpr ⟨hj, hZm.1 hE, hEN, hb, ∅, ZFSet.omega_zero, _, (hx j).1, _,
      zfNat_mem_omega (m j), hLi.mpr ⟨rfl, rfl, rfl⟩, ZFSet.empty_subset _, hn⟩⟩
  · obtain ⟨j, hj⟩ := hcl a ha hβa n hn
    refine ⟨_, zfNat_mem_omega j, fun y i z E h ↦ ?_⟩
    obtain ⟨-, -, -, -, k, -, a', -, n', -, h, -, hE⟩ := pair_mem_hitSet.mp h
    obtain ⟨rfl, rfl, rfl⟩ := hLi.mp h
    exact fun v hv ↦ hj v (hE v hv)

end Families

section Iteration

variable {M : CTM.{u}} {κ T B θ N q L w₀ : ZFSet.{u}}

/-- The hits for the generic submodel are the hits for the submodel. -/
theorem hitSet_extend {P : ForcingPoset M.carrier} (hm : Model M.carrier θ N)
    (hP : P.P ∈ N) (hL : P.le ∈ N) (ho : P.one ∈ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hq : IsNGenericIn M.carrier P N q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    hitSet (M.extend P hG).carrier T B (genericSubmodel P N G)
      (Model.height (M.extend P hG).carrier (genericSubmodel P N G)) L =
      hitSet M.carrier T B N (Model.height M.carrier N) L := by
  have hg {A x : ZFSet.{u}} (hA : A ∈ N) (hx : x ∈ A) : x ∈ genericSubmodel P N G ↔ x ∈ N := by
    constructor
    · intro h
      obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp h
      exact genericSubmodel_val_mem_ground M P hm.mem hm.regular hm.omega hpow hm.elem hP hL ho hA
        hτ hτn hq hG hqG hx
    · exact fun h ↦ (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, hm.check_mem ho h,
        isName_check P.one_mem_P x, val_check hG.one_mem x⟩
  have hh : Model.height (M.extend P hG).carrier (genericSubmodel P N G) =
      Model.height M.carrier N := by
    ext x
    rw [Model.height, Model.height, h1, ZFSet.mem_inter, ZFSet.mem_inter]
    exact and_congr_left fun hx ↦ hg (hm.aleph1 hP) hx
  rw [hh, hitSet_congr h1]
  ext w
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  all_goals
    obtain ⟨hw, n, hn, x, hx, i, hi, z, hz, E, hE, rfl, hN, h⟩ := ZFSet.mem_sep.mp h
    have hu := (ZFSet.pair_mem_prod.mp hw).2
  · exact ZFSet.mem_sep.mpr ⟨hw, n, hn, x, hx, i, hi, z, hz, E, hE, rfl,
      (hg (params_mem hm hP).2.2.2.2 hu).mp hN, h⟩
  · exact ZFSet.mem_sep.mpr ⟨hw, n, hn, x, hx, i, hi, z, hz, E, hE, rfl,
      (hg (params_mem hm hP).2.2.2.2 hu).mpr hN, h⟩

/-- The parameters for a good submodel. -/
theorem ctx_of_model (hm : Model M.carrier θ N) (hT : T ∈ M.carrier) (hB : B ∈ M.carrier)
    (hL : L ∈ M.carrier) (hI : graded M.carrier ∈ N) (hJ : rows M.carrier ∈ N)
    (he : rel M.carrier T ∈ N) :
    Ctx M.carrier θ N (graded M.carrier) (rows M.carrier) (rel M.carrier T)
      (hitSet M.carrier T B N (Model.height M.carrier N) L) := by
  refine ⟨hm, hI, hJ, he, hitSet_mem hT hB hm.elem.1 (trans aleph1In_mem hm.height_mem) hL,
    fun n i h ↦ ?_, fun mc hmc ↦ ?_⟩
  · obtain ⟨x, -, i, -, z, -, E, -, rfl⟩ :=
      exists_tup (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)).2
    exact (pair_mem_hitSet.mp h).2.2.1
  · obtain ⟨m, hm', c, hc, rfl⟩ := ZFSet.mem_prod.mp hmc
    have h0 : (∅ : ZFSet.{u}) ∈ finSets M.carrier := mem_finSets.mpr
      ⟨ZFSet.empty_subset _, by simp⟩
    have hu : Tup m ∅ ∅ ∅ ∈ graded M.carrier := mem_graded.mpr ⟨hm',
      omega_subset_alephNatIn 1 ZFSet.omega_zero, ZFSet.omega_zero, h0⟩
    exact ⟨_, hu, pair_mem_rel.mpr ⟨⟨hm', hc⟩, hu, fun _ h ↦ h,
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩

private theorem def_bad : PureFormula fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
    ρ 0 ⊆ ρ 5 ∧ (∀ c ∈ ρ 4, ∃ F ∈ ρ 0, ∀ x ∈ F, ¬ ∃ a ∈ ρ 2, ∃ n ∈ ρ 3,
      ZFSet.pair a n ∈ c ∧ Nb (ρ 1) a n x) ∧
    ¬ ∃ β ∈ ρ 2, ∀ a ∈ ρ 2, β ∈ a → ∀ n ∈ ρ 3, ∃ F ∈ ρ 0, Near (ρ 1) a n F :=
  ((PureDelta0.subset 0 5).and ((PureDelta0.ball 4 (.bex 1 (.ball 0
    (delta0_cov 5 4 2 0 6).not))).and (PureDelta0.bex 2 (.ball 3 ((PureDelta0.mem 1 0).imp
      (.ball 5 (.bex 3 (delta0_near 5 2 1 0)))))).not)).toPureFormula

variable (S : CSIterSpec M κ)

/-- The names of the parameters. -/
private noncomputable def nms (V : Set ZFSet.{u}) [TransitiveModel V] (o σ T : ZFSet.{u}) :
    ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => check o T
  | 2 => check o (aleph1In V)
  | 3 => check o ZFSet.omega
  | 4 => check o (codes V)
  | _ => check o (finSets V)

/-- **Iterations keep full systems.** Let `T` be a dense system of the ground model which guesses
graded families. Let the iterands of a countable support iteration of proper posets have guarded
generic conditions for all submodels which contain `T` and a parameter, and for lists with hits for
all late points. Then `T` is full in the last model. -/
theorem isFullIn_iteration_of_guesses (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hT : T ∈ M.carrier) (hB : B ∈ M.carrier) (hTd : IsDenseSystemIn M.carrier T)
    (hg : Guesses M.carrier T B) (hw₀ : w₀ ∈ M.carrier)
    (hstep : ∀ θ N, Model M.carrier θ N → w₀ ∈ N → ∀ L ∈ M.carrier, ∀ γ (hγ : γ ∈ κ), γ ∈ N →
      (stage S hγ).P ∈ N → (stage S hγ).le ∈ N → (stage S hγ).one ∈ N →
      ∀ K (hK : IsGeneric (stage S hγ) K),
      T ∈ genericSubmodel (stage S hγ) N K →
      ListFor (M.extend _ hK).carrier T B (genericSubmodel (stage S hγ) N K) L →
      OneStep (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) θ
        (genericSubmodel (stage S hγ) N K) (graded (M.extend _ hK).carrier)
        (rows (M.extend _ hK).carrier) (rel (M.extend _ hK).carrier T)
        (hitSet (M.extend _ hK).carrier T B (genericSubmodel (stage S hγ) N K)
          (Model.height (M.extend _ hK).carrier (genericSubmodel (stage S hγ) N K)) L))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert κ κ)) G) :
    IsFullIn (M.extend _ hG).carrier T := by
  let Q := csIterPoset M S (ZFSet.mem_insert κ κ)
  have hprop {k : ZFSet.{u}} (hk : k ∈ insert κ κ) := csIter_isProper_of_shelahIH S hk
    (csIter_shelah_extension S hproper hk)
  have h1 {k : ZFSet.{u}} (hk : k ∈ insert κ κ) {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset M S hk) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hprop hk) hK
  intro Y hY hYs _ hYu
  by_contra hno
  obtain ⟨σ, hσ, hσn, rfl⟩ := hY
  have hv {K} (hK : IsGeneric Q K) (x : ZFSet.{u}) : val K (check Q.one x) = x :=
    val_check hK.one_mem x
  have hck {x : ZFSet.{u}} (hx : x ∈ M.carrier) := check_mem Q.one_mem hx
  obtain ⟨p, hpG, hbad⟩ := RowHitting.exists_forces hG def_bad (ρ := nms M.carrier Q.one σ T)
    (by
      rintro (_ | _ | _ | _ | _ | _)
      exacts [hσ, hck hT, hck aleph1In_mem, hck omega_mem, hck codes_mem, hck finSets_mem])
    (by rintro (_ | _ | _ | _ | _ | _) <;> first | assumption | exact isName_check Q.one_mem_P _)
    (by
      simp only [Function.comp_apply, nms, hv hG]
      rw [finSets_congr (h1 _ hG)] at hYs
      rw [unbdd_congr (h1 _ hG)] at hYu
      rw [hasLimits_congr (h1 _ hG)] at hno
      exact ⟨hYs, hYu, hno⟩)
  have hκ := csIter_mem_M S (ZFSet.mem_insert κ κ)
  obtain ⟨θ, N, hm, hN, hgood⟩ := hg [σ, w₀, T, κ, Q.P, Q.le, Q.one, p, powersetIn M.carrier Q.P,
    graded M.carrier, rows M.carrier, rel M.carrier T] (by
      simp [hσ, hw₀, hT, hκ, Q.P_mem, Q.le_mem, Q.one_mem, trans Q.P_mem (hG.subset hpG),
        powersetIn_mem Q.P_mem, graded_mem, rows_mem, rel_mem hT])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hN
  obtain ⟨hσN, hwN, hTN, hκN, hPN, hLN, hoN, hpN, hpow, hI, hJ, he⟩ := hN
  replace hpow := hm.elem.2.2.1 hpow
  obtain ⟨L, hL, hhits, β, hβ, hlist⟩ := hgood.exists_list hm hT hTd
  have hctx := ctx_of_model hm hT hB hL hI hJ he
  have hS : Stage S (ZFSet.mem_insert κ κ) θ N := ⟨hPN, hLN, hpow⟩
  obtain ⟨r, hrp, hrg, hrG⟩ := exists_guarded S hctx hproper hS hκN hlim hhits
    (fun γ hγ hγN K hK ⟨q, hqK, hq⟩ ↦ by
      have hk := ZFSet.mem_insert_of_mem κ hγ
      have hSγ := hS.earlier hm hk ((csIter_isOrdinal S (ZFSet.mem_insert κ κ)).isTransitive _ hγ)
        hγN
      have ho : (stage S hγ).one ∈ N :=
        elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hκN⟩
      have h1' : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := h1 hk hK
      have h := hstep θ N hm hwN L hL γ hγ hγN hSγ.carrier hSγ.order ho K hK
        ((mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hTN,
          isName_check (stage S hγ).one_mem_P T, val_check hK.one_mem T⟩) (by
            unfold ListFor
            rw [hitSet_extend hm hSγ.carrier hSγ.order ho hSγ.power hq hK hqK h1', h1']
            exact ⟨β, hβ, hlist⟩)
      rwa [hitSet_extend hm hSγ.carrier hSγ.order ho hSγ.power hq hK hqK h1', graded_congr h1',
        rows_congr h1', rel_congr h1'] at h) hpN (hG.subset hpG)
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hrg.1
  obtain ⟨hYs', hYu', hno'⟩ := hbad K hK (hK.upward hrK (hG.subset hpG) hrp)
  simp only [Function.comp_apply, nms, hv hK] at hYs' hYu' hno'
  have h1K := h1 _ hK
  have hmK := (hctx.extend (hprop _) hpow hPN hLN hoN hrg hK hrK).model
  have hYK : val K σ ∈ genericSubmodel Q N K :=
    (mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨σ, hσN, hσn, rfl⟩
  have hW := ofFamily_mem hmK hYK
  have hWm := ofFamily_meets (T := T) (by rwa [finSets_congr h1K]) ((unbdd_congr h1K).mpr hYu')
  rw [graded_congr h1K, rows_congr h1K, rel_congr h1K] at hWm
  refine hno' ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨n', hn', hnear⟩ := hlist a ha hβa n hn
  obtain ⟨u, hu, hnu⟩ := hrG.hits hctx hpow hPN hLN hoN hK hrK _ hW hWm n' hn'
  obtain ⟨x, -, i, -, z, -, E, -, rfl⟩ := exists_tup (hWm.1 hu)
  exact ⟨E, mem_ofFamily hu, hnear x i z E hnu⟩

/-- The system gives a countably compact dense system in the last model. -/
theorem existsCompactDenseSystemIn_of_full {W : Set ZFSet.{u}} [TransitiveModel W]
    (hsub : M.carrier ⊆ W) (h1 : aleph1In W = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (hTd : IsDenseSystemIn M.carrier T) (hf : IsFullIn W T) : ExistsCompactDenseSystemIn W :=
  have h := hTd.mono_full hsub h1 hf
  ⟨T, hsub hT, h, h.isCompactIn hf⟩

end Iteration

end TopologyByExample.Forcing.GradedFull
