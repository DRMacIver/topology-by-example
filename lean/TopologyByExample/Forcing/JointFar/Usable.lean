/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.JointFar.Ranks
public import TopologyByExample.Forcing.JointFar.Shift
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Usable sets

Let `K` be a countable elementary submodel and `δ = K ∩ ω₁`. An index is a triple `(r, (e, R))` in
`K` of a natural number, a countable set of tasks and a relation in the family. For a set `O` of
natural numbers and an index, we consider the ultrafilters `y` with number below `δ` which have a
witness of the following kind: a pair `(r', γ)` in a coherent set `X` for some `e' ⊇ e` and
`R' ⊇ R`, all in `K`, with `r' ≥ r`, such that `y` contains the first `γ` sets of the sequence and
is inside some `W` in `K` for `R'`, and `W` is almost contained in `O` on one of these `γ` sets. The
set `O` is usable if there is such an ultrafilter for every index.

* The set of all natural numbers is usable.
* If each index has an ultrafilter as above containing `F`, and `F` is far from the complement of
  `G` for some relation of `K`, then `O ∩ G` is usable.
* For each promise with a bound below `δ` there are a usable subset of `O` and an index such that
  uncountably many sets of the promise belong to all ultrafilters of this index.
* For each relation there is a usable subset of `O` which is far from a set almost containing a
  member of the sequence.
* For each task in `K` and each index there is an ultrafilter for this index which meets the task.

The relation may be replaced by its image under an isomorphism of submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {F G K O Q R W d f s t t' y β θ : ZFSet.{u}} {σ : ZFSet.{u} → ZFSet.{u}}

/-! ### Indices -/

/-- A natural number, a countable set of tasks and a relation in the family. -/
def IsIndex (V : Set ZFSet.{u}) [TransitiveModel V] (E t : ZFSet.{u}) : Prop :=
  IsCountableIn V (fst (snd t)) ∧ (∀ d ∈ fst (snd t), IsTask V E d) ∧ snd (snd t) ∈ E

/-- The set of indices of the submodel. -/
def indices (V : Set ZFSet.{u}) [TransitiveModel V] (E K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsIndex V E) (ZFSet.prod ZFSet.omega (ZFSet.prod K K))

theorem mem_indices {r e : ZFSet.{u}} : ZFSet.pair r (ZFSet.pair e R) ∈ indices V E K ↔
    r ∈ ZFSet.omega ∧ e ∈ K ∧ R ∈ K ∧ IsCountableIn V e ∧ (∀ d ∈ e, IsTask V E d) ∧ R ∈ E := by
  rw [indices, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
  simp only [IsIndex, fst_pair, snd_pair, and_assoc]

theorem exists_of_mem_indices (ht : t ∈ indices V E K) : ∃ r e R,
    t = ZFSet.pair r (ZFSet.pair e R) ∧ r ∈ ZFSet.omega ∧ e ∈ K ∧ R ∈ K ∧ IsCountableIn V e ∧
      (∀ d ∈ e, IsTask V E d) ∧ R ∈ E := by
  obtain ⟨r, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp ht).1
  obtain ⟨e, -, R, -, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨r, e, R, rfl, mem_indices.mp ht⟩

/-- Each component of the index `t` is contained in the one of `t'`. -/
def IndexLe (t t' : ZFSet.{u}) : Prop :=
  fst t ⊆ fst t' ∧ fst (snd t) ⊆ fst (snd t') ∧ snd (snd t) ⊆ snd (snd t')

theorem IndexLe.trans (h : IndexLe s t) (h' : IndexLe t t') : IndexLe s t' :=
  ⟨fun _ hx ↦ h'.1 (h.1 hx), fun _ hx ↦ h'.2.1 (h.2.1 hx), fun _ hx ↦ h'.2.2 (h.2.2 hx)⟩

theorem definable_isTask (hE : E ∈ V) : Definable1 V (IsTask V E) := by
  have h1 := aleph1In_mem (M := V)
  unfold IsTask
  zfdef

theorem indices_mem (hE : E ∈ V) (hK : K ∈ V) : indices V E K ∈ V := by
  have h : Definable1 V (IsIndex V E) := DefinablePred.and ?_ (.and ?_ ?_)
  · exact sep_mem_of_definable h (prod_mem omega_mem (prod_mem hK hK))
  · exact definable1_isCountableIn.app (defTerm_fst (defTerm_snd (.var 0)))
  · exact .ball' (defTerm_fst (defTerm_snd (.var 0))) ((definable_isTask hE).app (.var 0))
  · exact .mem' (defTerm_snd (defTerm_snd (.var 0))) (.const hE)

theorem indices_countable (hE : E ∈ V) (hK : K ∈ V) (hc : IsCountableIn V K) :
    IsCountableIn V (indices V E K) := by
  have h := prod_mem hK hK
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  exact isCountableIn_of_subset (indices_mem hE hK) (prod_mem hω h) ZFSet.sep_subset
    (isCountableIn_prod hω h isCountableIn_omega (isCountableIn_prod hK hK hc hc))

/-- Two indices, a relation and a task have a common upper bound. -/
theorem ParModel.exists_above (hK : ParModel V θ K E k B)
    (hd : ∀ R ∈ E, ∀ R' ∈ E, ∃ S ∈ E, R ⊆ S ∧ R' ⊆ S)
    (ht : t ∈ indices V E K) (ht' : t' ∈ indices V E K) :
    ∃ u ∈ indices V E K, IndexLe t u ∧ IndexLe t' u := by
  obtain ⟨r, e, R, rfl, hr, heK, hRK, hec, he, hR⟩ := exists_of_mem_indices ht
  obtain ⟨r', e', R', rfl, hr', heK', hRK', hec', he', hR'⟩ := exists_of_mem_indices ht'
  have hM := hK.toModel
  have hne : ∃ x, x ∈ K := ⟨e, heK⟩
  have hEK := hK.rels
  obtain ⟨S, hS, h1, h2⟩ := hd R hR R' hR'
  obtain ⟨S, hSK, hS⟩ := hM.pick (sep_mem_model hM hEK
    (R := fun S ↦ (∀ x ∈ R, x ∈ S) ∧ ∀ x ∈ R', x ∈ S) (by bdef hne))
    ⟨S, ZFSet.mem_sep.mpr ⟨hS, fun _ h ↦ h1 h, fun _ h ↦ h2 h⟩⟩
  obtain ⟨hS, h1, h2⟩ := ZFSet.mem_sep.mp hS
  have hu : e ∪ e' ∈ K := by
    have h : ({e, e'} : ZFSet.{u}) ∈ K := hM.finite_mem heK
      ((Set.toFinite ({e, e'} : Set ZFSet.{u})).subset fun x hx ↦ ZFSet.mem_pair.mp hx)
        fun z hz ↦ (ZFSet.mem_pair.mp hz).elim (· ▸ heK) (· ▸ heK')
    exact hM.sUnion_mem h
  refine ⟨ZFSet.pair (r ∪ r') (ZFSet.pair (e ∪ e') S), mem_indices.mpr
    ⟨union_mem_of_isOrdinal isOrdinal_omega hr hr', hu, hSK, isCountableIn_union (hM.trans heK)
      (hM.trans heK') hec hec', fun d hd ↦ (ZFSet.mem_union.mp hd).elim (he d) (he' d), hS⟩, ?_, ?_⟩
  all_goals simp only [IndexLe, fst_pair, snd_pair]
  · exact ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ h1 _ h⟩
  · exact ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      fun _ h ↦ h2 _ h⟩

/-! ### The ultrafilters of an index -/

/-- The ultrafilter `y` has a witness for the set `O` and the index `t`. -/
def IsPoint (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K O t y : ZFSet.{u}) : Prop :=
  y ∈ Model.height V K ∧ ∃ e ∈ K, ∃ R ∈ E, ∃ X ∈ K, ∃ r ∈ ZFSet.omega.{u},
    ∃ γ ∈ Model.height V K, ∃ α ∈ γ, ∃ W ∈ realsIn V,
      (IsCountableIn V e ∧ (∀ d ∈ e, IsTask V E d) ∧ Coherent V e R X ∧ R ∈ K) ∧
      (fst t ⊆ r ∧ fst (snd t) ⊆ e ∧ snd (snd t) ⊆ R) ∧ ZFSet.pair r γ ∈ X ∧ W ∈ K ∧
      (∀ ζ ∈ γ, In k y (apply B ζ)) ∧ Inside V R k y W ∧ AlmostSubset (W ∩ apply B α) O

/-- For each index the set `O` has an ultrafilter. -/
def Usable (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K O : ZFSet.{u}) : Prop :=
  ∀ t ∈ indices V E K, ∃ y ∈ Model.height V K, IsPoint V E k B K O t y

theorem IsPoint.mono (h : IsPoint V E k B K O t' y) (hO : O ⊆ G) (ht : IndexLe t t') :
    IsPoint V E k B K G t y := by
  obtain ⟨hy, e, he, R, hR, X, hX, r, hr, γ, hγ, α, hα, W, hW, h1, ⟨h2, h3, h4⟩, h5, h6, h7, h8,
    N, hN, h9⟩ := h
  exact ⟨hy, e, he, R, hR, X, hX, r, hr, γ, hγ, α, hα, W, hW, h1, ⟨fun _ h ↦ h2 (ht.1 h),
    fun _ h ↦ h3 (ht.2.1 h), fun _ h ↦ h4 (ht.2.2 h)⟩, h5, h6, h7, h8, N, hN,
      fun n hn hNn ↦ hO (h9 n hn hNn)⟩

section Definability

variable {t₁ t₂ t₃ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- It is definable to be an ultrafilter of an index. -/
theorem definable_isPoint (hE : E ∈ V) (hk : k ∈ V) (hB : B ∈ V) (hK : K ∈ V)
    (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂) (h₃ : DefTerm V t₃) :
    DefinablePred V fun ρ ↦ IsPoint V E k B K (t₁ ρ) (t₂ ρ) (t₃ ρ) := by
  have h1 := aleph1In_mem (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hδ := inter_mem hK h1
  have hsub {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a) (hb : DefTerm V b) :
      DefinablePred V fun ρ ↦ a ρ ⊆ b ρ := by
    have h : Definable2 V fun a b : ZFSet.{u} ↦ ∀ x ∈ a, x ∈ b := by zfdef
    exact (h.app ha hb).of_iff fun _ _ ↦ Iff.rfl
  have hcoh : Definable3 V (Coherent V) := by
    unfold Coherent
    zfdef
  unfold IsPoint In
  refine .and (.mem' h₃ (.const hδ)) (.bex' (.const hK) (.bex' (.const hE) (.bex' (.const hK)
    (.bex' (.const hω) (.bex' (.const hδ) (.bex' (.var 0) (.bex' (.const realsIn_mem) (.and
      (.and ?_ (.and ?_ (.and ?_ ?_))) (.and (.and ?_ (.and ?_ ?_)) (.and ?_ (.and ?_ (.and ?_
        (.and ?_ ?_)))))))))))))
  · exact definable1_isCountableIn.app (.var 6)
  · exact .ball' (.var 6) ((definable_isTask hE).app (.var 0))
  · exact hcoh.app (.var 6) (.var 5) (.var 4)
  · exact .mem' (.var 5) (.const hK)
  · exact hsub (defTerm_fst h₂).shift.shift.shift.shift.shift.shift.shift (.var 3)
  · exact hsub (defTerm_fst (defTerm_snd h₂)).shift.shift.shift.shift.shift.shift.shift (.var 6)
  · exact hsub (defTerm_snd (defTerm_snd h₂)).shift.shift.shift.shift.shift.shift.shift (.var 5)
  · exact .mem' (.pair (.var 3) (.var 2)) (.var 4)
  · exact .mem' (.var 0) (.const hK)
  · exact .ball' (.var 2) (.mem' (.pair h₃.shift.shift.shift.shift.shift.shift.shift.shift
      (.apply (.const hB) (.var 0))) (.const hk))
  · exact definable_inside hk (.var 5) h₃.shift.shift.shift.shift.shift.shift.shift (.var 0)
  · exact definable2_almostSubset.app (.inter (.var 0) (.apply (.const hB) (.var 1)))
      h₁.shift.shift.shift.shift.shift.shift.shift

/-- It is definable to be usable. -/
theorem definable_usable (hE : E ∈ V) (hk : k ∈ V) (hB : B ∈ V) (hK : K ∈ V) :
    Definable1 V (Usable V E k B K) := by
  unfold Usable
  exact .ball' (.const (indices_mem hE hK)) (.bex' (.const (inter_mem hK aleph1In_mem))
    (definable_isPoint hE hk hB hK (.var 2) (.var 1) (.var 0)))

end Definability

namespace JointSetting

variable (S : JointSetting V E Z k B) (hK : ParModel V θ K E k B)

include S

/-- The ultrafilters of an index contain the set. -/
theorem in_of_isPoint (hO : O ∈ realsIn V) (h : IsPoint V E k B K O t y) : In k y O := by
  obtain ⟨-, e, he, R, hR, X, hX, r, hr, γ, hγ, α, hα, W, hW, -, -, -, -, h7, h8, h9⟩ := h
  exact S.up (S.inter ((S.setting R hR).in_of_inside hW h8) (h7 α hα)) hO h9

include hK

/-- The set of all natural numbers is usable. -/
theorem usable_omega : Usable V E k B K ZFSet.omega := by
  intro t ht
  obtain ⟨r, e, R, rfl, hr, heK, hRK, hec, he, hR⟩ := exists_of_mem_indices ht
  have hM := hK.toModel
  have T := S.setting R hR
  have hω := hM.omega_mem heK
  have hne : ∃ x, x ∈ K := ⟨e, heK⟩
  have hkK := hK.list
  have hBK := hK.seq
  have hPK := hK.real
  obtain ⟨X, hXK, hX, γ, hγ, h0, h⟩ := exists_coherent_model hM heK hec he hR hRK hr
  obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp hγ
  obtain ⟨y, hy, h1⟩ := T.exists_in (T.seq_reals hγ1) (T.seq_infinite hγ1)
  obtain ⟨y, hyK, h2⟩ := hM.pick (sep_mem_model hM (hM.aleph1 heK)
    (R := fun y ↦ ∃ b ∈ realsIn V, ZFSet.pair γ b ∈ B ∧ ZFSet.pair y b ∈ k) (by bdef hne))
      ⟨y, ZFSet.mem_sep.mpr ⟨hy, (T.in_apply_iff hγ1).mp h1⟩⟩
  obtain ⟨hy, h2⟩ := ZFSet.mem_sep.mp h2
  have hyγ := (T.in_apply_iff hγ1).mpr h2
  have hyδ := ZFSet.mem_inter.mpr ⟨hyK, hy⟩
  have hyω : In k y ZFSet.omega :=
    S.up hyγ omega_reals (.of_subset (sub_omega (T.seq_reals hγ1)))
  have hco : co (ZFSet.omega : ZFSet.{u}) = ∅ :=
    (ZFSet.eq_empty _).mpr fun n hn ↦ (mem_co.mp hn).2 (mem_co.mp hn).1
  refine ⟨y, hyδ, hyδ, e, heK, R, hR, X, hXK, r, hr, γ, hγ, ∅, h0, _, omega_reals, ⟨hec, he, hX,
    hRK⟩, ⟨?_, ?_, ?_⟩, h, hω, fun ζ hζ ↦ ?_, ⟨_, omega_reals, hyω, hco ▸ T.far_empty⟩,
      .of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  · rw [fst_pair]
  · rw [snd_pair, fst_pair]
  · rw [snd_pair, snd_pair]
  · have hζ1 := isOrdinal_aleph1In.isTransitive _ hγ1 hζ
    exact S.up hyγ (T.seq_reals hζ1) (T.seq_anti hγ1 hζ)

/-- **Intersections.** If for each index some ultrafilter contains `F`, and `F` is far from the
complement of `G`, then the intersection with `G` is usable. -/
theorem usable_inter (hσ : Side V E k B K σ) (hF : ∀ R ∈ E, NoFree V R) (hQ : Q ∈ E) (hQK : Q ∈ K)
    (hG : G ∈ realsIn V) (hFr : F ∈ realsIn V) (h : Far (σ Q) (co G) F)
    (hO : ∀ t ∈ indices V E K, ∃ y, IsPoint V E k B K O t y ∧ In k y F) :
    Usable V E k B K (O ∩ G) := by
  intro t ht
  obtain ⟨r₀, e₀, R₀, rfl, hr₀, heK₀, hRK₀, hec₀, he₀, hR₀⟩ := exists_of_mem_indices ht
  obtain ⟨t', ht', h1, h2⟩ := hK.exists_above S.directed ht
    (mem_indices.mpr ⟨hr₀, heK₀, hQK, hec₀, he₀, hQ⟩)
  obtain ⟨y, hy, hyF⟩ := hO t' ht'
  obtain ⟨hyδ, e, he, R, hR, X, hX, r, hr, γ, hγ, α, hα, W, hW, ⟨h3, h4, h5, hRK⟩, ⟨h6, h7, h8⟩, h9,
    hWK, hyB, hyW, hWO⟩ := hy
  have hQR : Q ⊆ R := fun x hx ↦ h8 (h2.2.2 (by simpa only [snd_pair] using hx))
  obtain ⟨y', hy', α', hα', W', hW', hWK', hWW, hαα, hyB', hyW', hWG⟩ := S.exists_shift hσ hK hR
    (hF R hR) hRK hγ hα hyδ hyB hW hWK hyW hG ⟨F, hFr, hyF, hσ.mono R hR hRK Q hQ hQK hQR h⟩
  have hγ1 := (ZFSet.mem_inter.mp hγ).2
  have hw {ζ} (h : ζ ∈ γ) : ζ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hγ1 h
  have hi := sub_omega (inter_reals hW' (S.seq_reals (hw hα')))
  refine ⟨y', hy', IsPoint.mono (t' := t') ?_ (fun _ h ↦ h) h1⟩
  refine ⟨hy', e, he, R, hR, X, hX, r, hr, γ, hγ, α', hα', W', hW', ⟨h3, h4, h5, hRK⟩,
    ⟨h6, h7, h8⟩, h9, hWK', hyB', hyW', (AlmostSubset.trans ?_ hWO hi).inter hWG hi⟩
  exact (AlmostSubset.of_subset fun _ h ↦ hWW (ZFSet.mem_inter.mp h).1).inter
    ((AlmostSubset.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2).trans
      (S.seq_le (hw hα') hαα (hw hα)) hi) hi

end JointSetting

/-- **Tasks.** For each index there is an ultrafilter which meets a given task. All ultrafilters
which are inside the same set and contain an initial part of the sequence given by the task are also
ultrafilters of the index. -/
theorem ParModel.exists_task (hK : ParModel V θ K E k B) (hO : Usable V E k B K O)
    (ht : t ∈ indices V E K) (hdK : d ∈ K) (hd : IsTask V E d) :
    ∃ R ∈ E, R ∈ K ∧ ∃ γ ∈ Model.height V K, ∃ β ∈ Model.height V K,
      ZFSet.pair R (ZFSet.pair γ β) ∈ d ∧ ∃ W ∈ realsIn V, W ∈ K ∧ ∃ y ∈ Model.height V K,
        In k y (apply B β) ∧ Inside V R k y W ∧ ∀ η ∈ Model.height V K,
          (∀ ζ ∈ γ, In k η (apply B ζ)) → Inside V R k η W → IsPoint V E k B K O t η := by
  obtain ⟨r₀, e₀, R₀, rfl, hr₀, heK₀, hRK₀, hec₀, he₀, hR₀⟩ := exists_of_mem_indices ht
  have hM := hK.toModel
  have hdV := hM.trans hdK
  have hins : insert d e₀ ∈ K := elemSubmodel_insert_mem hM.mem hM.regular hM.omega hM.elem.2.2
    hdK heK₀
  obtain ⟨y, -, hyδ, e, he, R, hR, X, hX, r, hr, γ, hγ, α, hα, W, hW, ⟨h3, h4, h5, hRK⟩,
    ⟨h6, h7, h8⟩, h9, hWK, hyB, hyW, hWO⟩ := hO _ (mem_indices.mpr
      ⟨isLimitOrdinal_omega.2.2 r₀ hr₀, hins, hRK₀, isCountableIn_insert hdV (hM.trans heK₀) hec₀,
        fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hd) (he₀ x), hR₀⟩)
  simp only [fst_pair, snd_pair] at h6 h7 h8
  have hγ1 := (ZFSet.mem_inter.mp hγ).2
  have hδ : ∀ {ζ}, ζ ∈ γ → ζ ∈ Model.height V K := fun h ↦
    (isOrdinal_aleph1In.mem hM.height_mem).isTransitive _ hγ h
  obtain ⟨γ', hγ', hαγ, hγX, hcat⟩ := h5 r hr γ hγ1 h9 r₀ (h6 (ZFSet.mem_insert _ _)) α hα
  obtain ⟨β, hβ, hβd⟩ := hcat d (h7 (ZFSet.mem_insert _ _))
  refine ⟨R, hR, hRK, γ', hδ hγ', β, hδ hβ, hβd, W, hW, hWK, y, hyδ, hyB β hβ, hyW,
    fun η hη hηB hηW ↦ ⟨hη, e, he, R, hR, X, hX, r₀, hr₀, γ', hδ hγ', α, hαγ, W, hW,
      ⟨h3, h4, h5, hRK⟩, ⟨?_, ?_, ?_⟩, hγX, hWK, hηB, hηW, hWO⟩⟩
  · rw [fst_pair]
  · rw [snd_pair, fst_pair]
    exact fun _ h ↦ h7 (ZFSet.mem_insert_of_mem _ h)
  · rw [snd_pair, snd_pair]
    exact h8

end TopologyByExample.Forcing.FarRelationRows.Joint
