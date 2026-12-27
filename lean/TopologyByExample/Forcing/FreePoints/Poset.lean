/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.FreePoints.Boxes
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# A poset which adds a set of points to each point family

A condition consists of a countable set `a` of pairs `(ξ, t)`, where `t` is a member of the family
with index `ξ`, and a countable set of promises. For each index `ξ` the points in `a` have to be
small: some countable part of the cover contains, for each point `s` of the family, a neighbourhood
of `s`, unless `s` has a neighbourhood without points of `a`. A promise is a family of boxes outside
the maximal ideal. A stronger condition may add points and promises. For each promise of the weaker
condition, the boxes which contain all new points have to form a promise of the stronger condition.

We also store the parameters in each condition, so that a map which fixes the set of conditions
fixes the parameters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel TreePoset
open FarRelationRows (fst snd fst_pair snd_pair fst_mem snd_mem definable_fst definable_snd
  defTerm_fst defTerm_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A J O a a' b c m p q r s t x ξ Φ : ZFSet.{u}}

/-- All points in `a'` which are not in `a` belong to the box `b`. -/
def Fits (V : Set ZFSet.{u}) [TransitiveModel V] (X a a' b : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, ∀ A ∈ realsIn V, ZFSet.pair ξ A ∈ b → ∀ t ∈ rlsq V, ZFSet.pair ξ t ∈ a' →
    ZFSet.pair ξ t ∉ a → NearIn t (· ∈ A)

/-- The boxes in `O` which contain all points in `a'` which are not in `a`. -/
def restr (V : Set ZFSet.{u}) [TransitiveModel V] (X O a a' : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Fits V X a a') O

/-- Some countable part of the cover with index `ξ` shows that the points in `a` are small. -/
def SmallAt (V : Set ZFSet.{u}) [TransitiveModel V] (φ a ξ : ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  ∃ c ∈ powersetIn V (realsIn V), IsCountableIn V c ∧ (∀ A ∈ c, ZFSet.pair ξ A ∈ φ) ∧
    ∀ s ∈ T, (∃ A ∈ c, NearIn s (· ∈ A)) ∨ ∃ m ∈ ZFSet.omega, ∀ t ∈ rlsq V, ZFSet.pair ξ t ∈ a →
      ¬ NearIn t fun j ↦ ZFSet.pair m j ∈ s

/-- The points in `a` are small at each index. -/
def Small (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ a : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, SmallAt V φ a ξ (sec V natPairs τ ξ)

/-- The set of promises. -/
def proms (V : Set ZFSet.{u}) [TransitiveModel V] (X J : ZFSet.{u}) : ZFSet.{u} := fms V X \ J

/-- The parameters of the poset. -/
def pars (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair X τ) (ZFSet.pair φ J))
    (ZFSet.pair (ZFSet.pair (realsIn V) (rlsq V)) (bxs V X))

/-- The condition with the given components. -/
def cond (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J a Φ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair a Φ) (pars V X τ φ J)

/-- The set of points of a condition. -/
def sup (p : ZFSet.{u}) : ZFSet.{u} := fst (fst p)

/-- The set of promises of a condition. -/
def pro (p : ZFSet.{u}) : ZFSet.{u} := snd (fst p)

@[simp] theorem sup_mk : sup (cond V X τ φ J a Φ) = a := by simp [sup, cond]
@[simp] theorem pro_mk : pro (cond V X τ φ J a Φ) = Φ := by simp [pro, cond]

/-- The set of conditions. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ Small V X τ φ (sup p))
    (ZFSet.prod (ZFSet.prod (ctbl V τ) (ctbl V (proms V X J))) {pars V X τ φ J})

/-- The order of the conditions. -/
def CondLe (V : Set ZFSet.{u}) [TransitiveModel V] (X q p : ZFSet.{u}) : Prop :=
  sup p ⊆ sup q ∧ ∀ O ∈ pro p, restr V X O (sup p) (sup q) ∈ pro q

theorem restr_subset : restr V X O a a' ⊆ O := ZFSet.sep_subset

theorem mem_restr : b ∈ restr V X O a a' ↔ b ∈ O ∧ Fits V X a a' b := ZFSet.mem_sep

theorem restr_self : restr V X O a a = O := by
  ext b
  exact mem_restr.trans (and_iff_left fun _ _ _ _ _ _ _ h h' ↦ (h' h).elim)

theorem Fits.trans {a'' : ZFSet.{u}} (h : Fits V X a a' b) (h' : Fits V X a' a'' b) :
    Fits V X a a'' b := fun ξ hξ A hA hp t ht ht'' hta ↦ by
  by_cases hta' : ZFSet.pair ξ t ∈ a'
  exacts [h ξ hξ A hA hp t ht hta' hta, h' ξ hξ A hA hp t ht ht'' hta']

theorem restr_restr {a'' : ZFSet.{u}} (h : a ⊆ a') (h' : a' ⊆ a'') :
    restr V X (restr V X O a a') a' a'' = restr V X O a a'' := by
  ext b
  simp only [mem_restr, and_assoc]
  exact and_congr_right fun _ ↦ ⟨fun h ↦ h.1.trans h.2,
    fun hf ↦ ⟨fun ξ hξ A hA hp t ht h1 ↦ hf ξ hξ A hA hp t ht (h' h1),
      fun ξ hξ A hA hp t ht h1 h2 ↦ hf ξ hξ A hA hp t ht h1 fun h3 ↦ h2 (h h3)⟩⟩

theorem mk_mem : cond V X τ φ J a Φ ∈ conds V X τ φ J ↔ a ∈ ctbl V τ ∧
    Φ ∈ ctbl V (proms V X J) ∧ Small V X τ φ a := by
  rw [conds, ZFSet.mem_sep, sup_mk, cond, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod,
    ZFSet.mem_singleton]
  tauto

theorem eq_mk (hp : p ∈ conds V X τ φ J) : p = cond V X τ φ J (sup p) (pro p) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨a, -, Φ, -, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain rfl := ZFSet.mem_singleton.mp hy
  change cond V X τ φ J a Φ = cond V X τ φ J (sup (cond V X τ φ J a Φ)) (pro (cond V X τ φ J a Φ))
  rw [sup_mk, pro_mk]

theorem mem_conds (hp : p ∈ conds V X τ φ J) : sup p ∈ ctbl V τ ∧ pro p ∈ ctbl V (proms V X J) ∧
    Small V X τ φ (sup p) := by
  rw [eq_mk hp, mk_mem] at hp
  exact hp

theorem CondLe.refl : CondLe V X p p :=
  ⟨fun _ h ↦ h, fun _ h ↦ (restr_self (V := V) (X := X)).symm ▸ h⟩

theorem CondLe.trans (h : CondLe V X r q) (h' : CondLe V X q p) : CondLe V X r p :=
  ⟨fun _ hx ↦ h.1 (h'.1 hx), fun O hO ↦ restr_restr (V := V) (X := X) h'.1 h.1 ▸ h.2 _ (h'.2 O hO)⟩

theorem rlsq_mem : rlsq V ∈ V := powersetIn_mem natPairs_mem

theorem mem_proms : O ∈ proms V X J ↔ O ∈ fms V X ∧ O ∉ J := ZFSet.mem_sdiff

theorem proms_mem (hX : X ∈ V) (hJ : J ∈ V) : proms V X J ∈ V := sdiff_mem (fms_mem hX) hJ

theorem sup_mem (hp : p ∈ V) : sup p ∈ V := fst_mem (fst_mem hp)

theorem pro_mem (hp : p ∈ V) : pro p ∈ V := snd_mem (fst_mem hp)

theorem definable_sup : Definable2 V fun y p : ZFSet.{u} ↦ y = sup p := by
  unfold sup
  zfdef [definable_fst]
  exact fun _ ↦ fst_mem

theorem definable_pro : Definable2 V fun y p : ZFSet.{u} ↦ y = pro p := by
  unfold pro
  zfdef [definable_fst, definable_snd]
  exact fun _ ↦ fst_mem

theorem definable_fits (hX : X ∈ V) : Definable3 V (Fits V X) := by
  have h1 := realsIn_mem (V := V)
  have h2 := rlsq_mem (V := V)
  unfold Fits NearIn
  zfdef

theorem restr_mem (hX : X ∈ V) (hO : O ∈ V) (ha : a ∈ V) (ha' : a' ∈ V) :
    restr V X O a a' ∈ V := by
  have h := definable_fits hX
  exact sep_mem_of_definable (by zfdef [h]) hO

theorem definable_small (hX : X ∈ V) (hτ : τ ∈ V) (hφ : φ ∈ V) :
    Definable1 V (Small V X τ φ) := by
  have h1 := realsIn_mem (V := V)
  have h2 := rlsq_mem (V := V)
  have h3 := powersetIn_mem h1
  have hc := definable1_isCountableIn (M := V)
  have h : Definable1 V fun a ↦ ∀ ξ ∈ X, ∃ c ∈ powersetIn V (realsIn V), IsCountableIn V c ∧
      (∀ A ∈ c, ZFSet.pair ξ A ∈ φ) ∧ ∀ s ∈ rlsq V, ZFSet.pair ξ s ∈ τ →
        ((∃ A ∈ c, NearIn s (· ∈ A)) ∨ ∃ m ∈ ZFSet.omega, ∀ t ∈ rlsq V, ZFSet.pair ξ t ∈ a →
          ¬ NearIn t fun j ↦ ZFSet.pair m j ∈ s) := by
    unfold NearIn
    zfdef [hc]
  refine h.of_iff fun ρ _ ↦ forall₂_congr fun ξ _ ↦ exists_congr fun c ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun s ↦ ?_
  rw [sec, ZFSet.mem_sep, and_imp]

theorem definable_condLe (hX : X ∈ V) : Definable2 V (CondLe V X) := by
  have hf := definable_fits hX
  have h : Definable2 V fun q p : ZFSet.{u} ↦ sup p ⊆ sup q ∧ ∀ O ∈ pro p, ∃ O' ∈ pro q,
      (∀ b ∈ O', b ∈ O ∧ Fits V X (sup p) (sup q) b) ∧
        ∀ b ∈ O, Fits V X (sup p) (sup q) b → b ∈ O' := by
    zfdef [hf, definable_sup, definable_pro] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ pro_mem
  refine h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ forall₂_congr fun O _ ↦ ?_
  constructor
  · rintro ⟨O', hO', h1, h2⟩
    rwa [show restr V X O _ _ = O' from ZFSet.ext fun b ↦ mem_restr.trans
      ⟨fun h ↦ h2 b h.1 h.2, h1 b⟩]
  · exact fun h ↦ ⟨_, h, fun b hb ↦ mem_restr.mp hb, fun b hb h ↦ mem_restr.mpr ⟨hb, h⟩⟩

/-! ### The poset -/

/-- The data from which we form the poset. -/
structure Setting (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J : ZFSet.{u}) : Prop where
  fams : Fams V X τ φ
  ideal : MaxIdeal V X τ φ J

namespace Setting

variable (S : Setting V X τ φ J)

include S

theorem pars_mem : pars V X τ φ J ∈ V :=
  pair_mem (pair_mem (pair_mem S.fams.index_mem S.fams.points_mem)
    (pair_mem S.fams.cover_mem S.ideal.mem)) (pair_mem (pair_mem realsIn_mem rlsq_mem)
      (bxs_mem S.fams.index_mem))

theorem conds_mem : conds V X τ φ J ∈ V := by
  have h := definable_small S.fams.index_mem S.fams.points_mem S.fams.cover_mem
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem (ctbl_mem S.fams.points_mem)
    (ctbl_mem (proms_mem S.fams.index_mem S.ideal.mem))) (singleton_mem S.pars_mem))
  zfdef [h, definable_sup]
  exact fun _ ↦ sup_mem

omit S in
theorem _root_.TopologyByExample.Forcing.PointProduct.small_empty : Small V X τ φ ∅ :=
  fun _ _ ↦ ⟨∅, (mem_powersetIn realsIn_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩,
    isCountableIn_empty,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ ↦ .inr ⟨∅, ZFSet.omega_zero,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

theorem one_mem : cond V X τ φ J ∅ ∅ ∈ conds V X τ φ J :=
  mk_mem.mpr ⟨(mem_ctbl S.fams.points_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _,
    isCountableIn_empty⟩, (mem_ctbl (proms_mem S.fams.index_mem S.ideal.mem)).mpr ⟨empty_mem V,
      ZFSet.empty_subset _, isCountableIn_empty⟩, small_empty⟩

omit S in
theorem condLe_one : CondLe V X p (cond V X τ φ J ∅ ∅) := by
  refine ⟨?_, fun O hO ↦ ?_⟩
  · rw [sup_mk]
    exact ZFSet.empty_subset _
  · rw [pro_mk] at hO
    exact (ZFSet.notMem_empty _ hO).elim

/-- The poset which adds a set of points to each family. -/
def poset : ForcingPoset V where
  P := conds V X τ φ J
  le := ZFSet.pairSep (CondLe V X) (conds V X τ φ J) (conds V X τ φ J)
  one := cond V X τ φ J ∅ ∅
  P_mem := S.conds_mem
  le_mem := pairSep_mem (definable_condLe S.fams.index_mem) S.conds_mem S.conds_mem
  one_mem := trans S.conds_mem S.one_mem
  one_mem_P := S.one_mem
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, hq, h₁⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, S.one_mem, condLe_one⟩

theorem le_iff : S.poset.Le q p ↔ q ∈ conds V X τ φ J ∧ p ∈ conds V X τ φ J ∧ CondLe V X q p :=
  pair_mem_pairSep

/-! ### Extending conditions -/

/-- A promise of a stronger condition is not in the ideal. -/
theorem restr_not_mem (hq : q ∈ conds V X τ φ J) (h : CondLe V X q p) (hO : O ∈ pro p) :
    restr V X O (sup p) (sup q) ∉ J :=
  (mem_proms.mp (((mem_ctbl (proms_mem S.fams.index_mem S.ideal.mem)).mp
    (mem_conds hq).2.1).2.1 (h.2 O hO))).2

/-- Promises can be added to a condition. -/
theorem insert_promise (hp : p ∈ conds V X τ φ J) (hO : O ∈ proms V X J) :
    cond V X τ φ J (sup p) (insert O (pro p)) ∈ conds V X τ φ J ∧
      CondLe V X (cond V X τ φ J (sup p) (insert O (pro p))) p := by
  have hPV := proms_mem S.fams.index_mem S.ideal.mem
  obtain ⟨h1, h2, h3⟩ := mem_conds hp
  obtain ⟨h5, h6, h7⟩ := (mem_ctbl hPV).mp h2
  have hOV := TransitiveModel.trans hPV hO
  refine ⟨mk_mem.mpr ⟨h1, (mem_ctbl hPV).mpr ⟨insert_mem hOV h5, fun g hg ↦ ?_,
    isCountableIn_insert hOV h5 h7⟩, h3⟩, by rw [sup_mk], fun g hg ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hg with rfl | hg
    exacts [hO, h6 hg]
  · rw [sup_mk, pro_mk, restr_self]
    exact ZFSet.mem_insert_of_mem _ hg

/-- **Dense sets.** Let `D` be dense and `p` a condition. The boxes on a countable set of indices
which contain no extension of `p` in `D` form a member of the ideal. -/
theorem dense_mem_ideal {D u : ZFSet.{u}} (hp : p ∈ conds V X τ φ J) (hD : D ∈ V)
    (hDs : D ⊆ conds V X τ φ J) (hd : ∀ q ∈ conds V X τ φ J, ∃ r ∈ D, CondLe V X r q)
    (hu : u ∈ V) (huX : u ⊆ X) (huc : IsCountableIn V u) :
    ZFSet.sep (fun b ↦ OnSet V X b u ∧ ¬ ∃ q ∈ D, CondLe V X q p ∧ Fits V X (sup p) (sup q) b)
      (bxs V X) ∈ J := by
  have hX := S.fams.index_mem
  have hf := definable_fits hX
  have hle := definable_condLe hX
  have hpV := TransitiveModel.trans S.conds_mem hp
  have hsV := sup_mem hpV
  have hO := sep_mem_fms (V := V) hX hu huX huc
    (P := fun b ↦ ¬ ∃ q ∈ D, CondLe V X q p ∧ Fits V X (sup p) (sup q) b) (by
      zfdef [hf, hle, definable_sup]
      exact fun _ ↦ sup_mem)
  by_contra hn
  obtain ⟨h1, h2⟩ := S.insert_promise hp (mem_proms.mpr ⟨hO, hn⟩)
  obtain ⟨q, hq, hqp⟩ := hd _ h1
  have h3 := S.restr_not_mem (hDs hq) hqp (by rw [pro_mk]; exact ZFSet.mem_insert _ _)
  rw [sup_mk] at h3
  refine h3 (?_ : _ ∈ J)
  rw [show restr V X _ (sup p) (sup q) = ∅ from (ZFSet.eq_empty _).mpr fun b hb ↦ by
    obtain ⟨hb, h4⟩ := mem_restr.mp hb
    exact (ZFSet.mem_sep.mp hb).2.2 ⟨q, hq, hqp.trans h2, h4⟩]
  exact S.ideal.empty_mem' S.fams

end Setting

end TopologyByExample.Forcing.PointProduct
