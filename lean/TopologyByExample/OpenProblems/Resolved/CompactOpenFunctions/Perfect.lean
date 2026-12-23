/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.LocallyFinite
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Nagami

/-!
# Perfect preimages of the compact-open space on Baire space

A clopen base and a locally finite network in countably many rows constrain the
images of compact fibres. A second argument treats domains embedded in products of
spaces with closed metrizable layers.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3.EncirclingNetworkBases

open Set Topology TopologicalSpace
open M1M3.CountableTopologyNetworks

variable {X : Type*} [TopologicalSpace X]

/-- Basic opens have countable intersection descriptions using one countable family. -/
def GuardedBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ D : Set (Set X), D.Countable ∧ (∀ W ∈ D, IsOpen W) ∧
    ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      ∃ O : ℕ → Set X, V = ⋂ j, O j ∧ ∀ j y, y ∈ V → ∃ W ∈ D, y ∈ W ∧ W ⊆ O j

/-- Every subfamily has closed union. -/
def ClosedSubunions (E : Set (Set X)) : Prop :=
  ∀ A ⊆ E, IsClosed (⋃₀ A)

/-- Complements of closed unions selected from the rows form a base. -/
def Encircles (E : ℕ → Set (Set X)) : Prop :=
  ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ A : ℕ → Set (Set X), (∀ n, A n ⊆ E n) ∧
    IsClosed (⋃ n, ⋃₀ A n) ∧ x ∈ (⋃ n, ⋃₀ A n)ᶜ ∧ (⋃ n, ⋃₀ A n)ᶜ ⊆ U

theorem row_tests (N : Network X) (E : Set (Set X)) (closed : ClosedSubunions E) :
    ∃ D : Set (Set X), D.Countable ∧ (∀ W ∈ D, IsOpen W) ∧
      ∀ A ⊆ E, ∀ x ∈ (⋃₀ A)ᶜ, ∃ W ∈ D, x ∈ W ∧ W ⊆ (⋃₀ A)ᶜ := by
  classical
  have : Countable N.sets := N.countable.to_subtype
  let bad (B : N.sets) := {F ∈ E | Disjoint F B.val}
  let hood (B : N.sets) : Set X := (⋃₀ bad B)ᶜ
  refine ⟨range hood, countable_range _, forall_mem_range.mpr
    (fun B => (closed (bad B) (fun _ h => h.1)).isOpen_compl), ?_⟩
  intro A sub x hx
  obtain ⟨V, vin, xv, va⟩ := N.refine (closed A sub).isOpen_compl x hx
  let B : N.sets := ⟨V, vin⟩
  refine ⟨hood B, mem_range_self B, ?_, ?_⟩
  · rintro ⟨F, ⟨_, df⟩, xf⟩
    exact Set.disjoint_left.mp df xf xv
  · intro y hy ya
    obtain ⟨F, fa, yf⟩ := ya
    have d : Disjoint F V := Set.disjoint_left.mpr (fun z zf zv => va zv ⟨F, fa, zf⟩)
    exact hy ⟨F, ⟨sub fa, d⟩, yf⟩

theorem guarded_of_encircling (N : Network X) (E : ℕ → Set (Set X))
    (closed : ∀ n, ClosedSubunions (E n)) (enc : Encircles E) : GuardedBase X := by
  classical
  choose D cd od test using fun n => row_tests N (E n) (closed n)
  refine ⟨⋃ n, D n, countable_iUnion cd, ?_, ?_⟩
  · intro W hw
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    exact od n W hn
  · intro U ou x hx
    obtain ⟨A, sub, hc, xa, inside⟩ := enc U ou x hx
    refine ⟨_, hc.isOpen_compl, xa, inside, fun j => (⋃₀ A j)ᶜ, compl_iUnion _, ?_⟩
    intro j y hy
    obtain ⟨W, wd, yw, ww⟩ := test j (A j) (sub j) y (fun h => hy (mem_iUnion.mpr ⟨j, h⟩))
    exact ⟨W, mem_iUnion.mpr ⟨j, wd⟩, yw, ww⟩

theorem countable_encircles {C : Set (Set X)} (cc : C.Countable)
    (closed : ∀ F ∈ C, IsClosed F)
    (enc : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ A ⊆ C, IsClosed (⋃₀ A) ∧
      x ∈ (⋃₀ A)ᶜ ∧ (⋃₀ A)ᶜ ⊆ U) : ∃ E : ℕ → Set (Set X),
      (∀ n, ClosedSubunions (E n)) ∧ Encircles E := by
  classical
  obtain ⟨F, hF⟩ := (cc.insert (∅ : Set X)).exists_eq_range (insert_nonempty _ _)
  let E (n : ℕ) : Set (Set X) := {F n}
  have fc (n : ℕ) : IsClosed (F n) := by
    have hm : F n ∈ insert (∅ : Set X) C := hF.symm ▸ mem_range_self n
    rcases mem_insert_iff.mp hm with h | h
    · simp [h]
    · exact closed _ h
  refine ⟨E, ?_, ?_⟩
  · intro n A sub
    by_cases h : F n ∈ A
    · have eq : A = {F n} := Subset.antisymm sub (singleton_subset_iff.mpr h)
      simpa [eq] using fc n
    · have eq : A = ∅ := eq_empty_iff_forall_notMem.mpr
        (fun B hb => h ((mem_singleton_iff.mp (sub hb)) ▸ hb))
      simp [eq]
  · intro U ou x hx
    obtain ⟨A, sub, ca, xa, ao⟩ := enc U ou x hx
    let S (n : ℕ) := A ∩ E n
    have eq : (⋃ n, ⋃₀ S n) = ⋃₀ A := by
      ext y
      constructor
      · intro hy
        obtain ⟨n, B, ⟨ha, _⟩, yb⟩ := mem_iUnion.mp hy
        exact mem_sUnion.mpr ⟨B, ha, yb⟩
      · rintro ⟨B, ba, yb⟩
        have mem : B ∈ range F := hF ▸ (mem_insert_of_mem _ (sub ba))
        obtain ⟨n, rfl⟩ := mem
        exact mem_iUnion.mpr ⟨n, F n, ⟨ba, mem_singleton _⟩, yb⟩
    refine ⟨S, fun _ => inter_subset_right, ?_, ?_, ?_⟩ <;> rwa [eq]

end M1M3.EncirclingNetworkBases

namespace M1M3.PerfectSigmaNetworks

open Set Topology TopologicalSpace
open M1M3.CountableTopologyNetworks

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

theorem lindelof_of_compact_fibers (N : Network X) (p : Z → X) (cm : IsClosedMap p)
    (compact : ∀ x, IsCompact (p ⁻¹' {x})) : LindelofSpace Z := by
  classical
  apply isLindelof_univ_iff.mp
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U ou cov
  choose t ht using fun x => (compact x).elim_finite_subcover U ou (subset_univ _ |>.trans cov)
  let V (x : X) := ⋃ i ∈ t x, U i
  have ov x : IsOpen (V x) := isOpen_iUnion (fun _ => isOpen_iUnion (fun _ => ou _))
  let W (x : X) := (p '' (V x)ᶜ)ᶜ
  have ow x : IsOpen (W x) := (cm _ (ov x).isClosed_compl).isOpen_compl
  have xw (x : X) : x ∈ W x := by
    rintro ⟨z, hz, eq⟩
    exact hz (ht x (show z ∈ p ⁻¹' {x} from eq))
  obtain ⟨S, cs, cover⟩ := subcover N univ (fun x => W x.val)
    (fun x => ow x.val) (fun x => xw x.val)
  let T : Set ι := ⋃ x ∈ S, (t x.val : Set ι)
  refine ⟨T, cs.biUnion (fun x _ => (t x.val).finite_toSet.countable), ?_⟩
  intro z _
  obtain ⟨x, xs, zw⟩ := cover ⟨p z, trivial⟩
  have zv : z ∈ V x.val := by
    by_contra hn
    exact zw ⟨z, hn, rfl⟩
  obtain ⟨i, hi, zu⟩ := mem_iUnion₂.mp zv
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨x, xs, hi⟩, zu⟩

theorem locally_finite_countable [LindelofSpace Z] (A : Set (Set Z))
    (lf : LocallyFinite (fun c : A => c.val)) : A.Countable := by
  classical
  have localTest (z : Z) : ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧
      {i : A | (i.val ∩ U).Nonempty}.Finite := by
    obtain ⟨t, tn, fin⟩ := lf z
    obtain ⟨U, sub, ou, zu⟩ := mem_nhds_iff.mp tn
    exact ⟨U, ou, zu, fin.subset fun i hi => hi.mono (inter_subset_inter_right _ sub)⟩
  choose U ou zu fin using localTest
  obtain ⟨S, cs, cover⟩ := isLindelof_univ.elim_countable_subcover U ou
    (fun z _ => mem_iUnion.mpr ⟨z, zu z⟩)
  let T : Set A := ⋃ z ∈ S, {i : A | (i.val ∩ U z).Nonempty}
  have ct : T.Countable := cs.biUnion (fun z _ => (fin z).countable)
  refine ((ct.image Subtype.val).insert (∅ : Set Z)).mono ?_
  intro B hb
  by_cases emp : B = ∅
  · exact Or.inl emp
  obtain ⟨z, zb⟩ := ne_empty_iff_nonempty.mp emp
  obtain ⟨w, sw, zw⟩ := mem_iUnion₂.mp (cover (Set.mem_univ z))
  exact Or.inr ⟨⟨B, hb⟩, mem_iUnion₂.mpr ⟨w, sw, z, zb, zw⟩, rfl⟩

/-- A network given as a countable union of locally finite families. -/
structure SigmaNetwork (Z : Type*) [TopologicalSpace Z] where
  /-- The families making up the network. -/
  rows : ℕ → Set (Set Z)
  locally_finite : ∀ n, LocallyFinite (fun c : rows n => c.val)
  refine : ∀ {U : Set Z}, IsOpen U → ∀ z ∈ U, ∃ n, ∃ B ∈ rows n, z ∈ B ∧ B ⊆ U

theorem network_of_sigma [LindelofSpace Z] (F : SigmaNetwork Z) : Nonempty (Network Z) := by
  refine ⟨⟨⋃ n, F.rows n,
    countable_iUnion (fun n => locally_finite_countable _ (F.locally_finite n)), ?_⟩⟩
  intro U ou z hz
  obtain ⟨n, B, hB, zb, sub⟩ := F.refine ou z hz
  exact ⟨B, mem_iUnion.mpr ⟨n, hB⟩, zb, sub⟩

end M1M3.PerfectSigmaNetworks

namespace M1M3.ZeroDimensionalPerfectNetworks

open Set Topology TopologicalSpace
open M1M3.CountableTopologyNetworks M1M3.EncirclingNetworkBases M1M3.PerfectSigmaNetworks

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- Every open neighbourhood contains a clopen neighbourhood of its centre. -/
def HasClopenBase (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ U : Set Z, IsOpen U → ∀ z ∈ U, ∃ B : Set Z, IsClopen B ∧ z ∈ B ∧ B ⊆ U

theorem closure_network [RegularSpace Z] (N : Network Z) :
    ∀ U : Set Z, IsOpen U → ∀ z ∈ U, ∃ B ∈ N.sets, z ∈ B ∧ closure B ⊆ U := by
  intro U ou z zu
  obtain ⟨T, nt, ct, tu⟩ := exists_mem_nhds_isClosed_subset (ou.mem_nhds zu)
  obtain ⟨W, wt, ow, zw⟩ := mem_nhds_iff.mp nt
  obtain ⟨B, bn, zb, bw⟩ := N.refine ow z zw
  exact ⟨B, bn, zb, (closure_minimal (bw.trans wt) ct).trans tu⟩

theorem encircling_image [RegularSpace Z] (N : Network Z) (clop : HasClopenBase Z)
    (p : Z → X) (cp : Continuous p) (cm : IsClosedMap p) (onto : Function.Surjective p)
    (compact : ∀ x, IsCompact (p ⁻¹' {x})) :
    ∃ C : Set (Set X), C.Countable ∧ (∀ F ∈ C, IsClosed F) ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ A ⊆ C, IsClosed (⋃₀ A) ∧
        x ∈ (⋃₀ A)ᶜ ∧ (⋃₀ A)ᶜ ⊆ U := by
  classical
  let closedImage (B : Set Z) := p '' closure B
  let C := closedImage '' N.sets
  refine ⟨C, N.countable.image _, ?_ , ?_⟩
  · rintro F ⟨B, _, rfl⟩
    exact cm _ isClosed_closure
  · intro U ou x xu
    let fiber := p ⁻¹' {x}
    have fit (z : fiber) : z.val ∈ p ⁻¹' U := by
      change p z.val ∈ U
      rw [show p z.val = x from z.property]
      exact xu
    choose B bc zb bu using fun z : fiber => clop _ (ou.preimage cp) z.val (fit z)
    obtain ⟨t, cover⟩ := (compact x).elim_finite_subcover B (fun z => (bc z).isOpen)
      (fun z hz => mem_iUnion.mpr ⟨⟨z, hz⟩, zb ⟨z, hz⟩⟩)
    let V := ⋃ z ∈ t, B z
    have vc : IsClopen V := isClopen_biUnion_finset (fun i _ => bc i)
    have vu : V ⊆ p ⁻¹' U := iUnion₂_subset (fun z _ => bu z)
    let A := closedImage '' {W ∈ N.sets | closure W ⊆ Vᶜ}
    have sub : A ⊆ C := image_mono (fun _ h => h.1)
    have eq : ⋃₀ A = p '' Vᶜ := by
      ext y
      constructor
      · rintro ⟨F, ⟨W, ⟨_, wv⟩, rfl⟩, z, zw, rfl⟩
        exact ⟨z, wv zw, rfl⟩
      · rintro ⟨z, zv, rfl⟩
        obtain ⟨W, wn, zw, wv⟩ := closure_network N _ vc.isClosed.isOpen_compl z zv
        exact ⟨closedImage W, ⟨W, ⟨wn, wv⟩, rfl⟩, z, subset_closure zw, rfl⟩
    refine ⟨A, sub, eq ▸ cm _ vc.isOpen.isClosed_compl, ?_, ?_⟩
    · rw [eq]
      rintro ⟨z, zv, zx⟩
      exact zv (cover (show z ∈ fiber from zx))
    · intro y hy
      obtain ⟨z, rfl⟩ := onto y
      apply vu
      by_contra bad
      exact hy (eq.symm ▸ (show p z ∈ p '' Vᶜ from ⟨z, bad, rfl⟩))

theorem guarded_image [RegularSpace Z] (N : Network X) (F : SigmaNetwork Z)
    (clop : HasClopenBase Z) (p : Z → X) (cp : Continuous p) (cm : IsClosedMap p)
    (onto : Function.Surjective p) (compact : ∀ x, IsCompact (p ⁻¹' {x})) : GuardedBase X := by
  have : LindelofSpace Z := lindelof_of_compact_fibers N p cm compact
  obtain ⟨up⟩ := network_of_sigma F
  obtain ⟨C, cc, closed, enc⟩ := encircling_image up clop p cp cm onto compact
  obtain ⟨E, rows, refine⟩ := countable_encircles cc closed enc
  exact guarded_of_encircling N E rows refine

end M1M3.ZeroDimensionalPerfectNetworks

namespace M1M3.EncirclingFunctionObstruction

open Set Topology TopologicalSpace
open scoped unitInterval
open M1M3.CountableTopologyNetworks M1M3.CompactTestNetworks M1M3.EncirclingNetworkBases
open M1M3.PerfectSigmaNetworks M1M3.ZeroDimensionalPerfectNetworks
open M1M3.OmittedFunctionValue M1M3.NagamiCompactTestObstruction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem cover_of_guarded [CompletelyRegularSpace Y] (N : Network X) (read : X → Y → ℝ)
    (ev : ∀ p, Continuous fun x => read x p) (lift : Maps Y → X) (clift : Continuous lift)
    (back : ∀ f y, read (lift f) y = (f y : ℝ)) (B : Set (Set Y))
    (empty : ∅ ∈ B) (join : ∀ K ∈ B, ∀ L ∈ B, K ∪ L ∈ B)
    (closedB : ∀ K ∈ B, IsClosed K) (base : HasTestBasis read B) (guarded : GuardedBase X) :
    ∃ K : ℕ → Set Y, (∀ n, K n ∈ B) ∧ ∀ p, ∃ n, p ∈ K n := by
  classical
  obtain ⟨D, cd, od, localBase⟩ := guarded
  obtain ⟨K, mono, inB, test⟩ := countable_support N read B empty join base D cd od
  refine ⟨K, inB, fun p => ?_⟩
  by_contra! miss
  let A := {x : X | read x p < (1/2 : ℝ)}
  have oa : IsOpen A := isOpen_lt (ev p) continuous_const
  let z : Maps Y := BoundedContinuousFunction.const Y (0 : I)
  have za : lift z ∈ A := by change read (lift z) p < 1/2; rw [back]; norm_num [z]
  obtain ⟨V, ov, zv, va, O, inter, guard⟩ := localBase A oa (lift z) za
  obtain ⟨f, fv, one⟩ := reach_one p K mono (fun n => closedB _ (inB n)) miss
    (lift ⁻¹' V) (ov.preimage clift) ⟨z, zv⟩ (fun n => lift ⁻¹' O n)
    (by rw [inter, preimage_iInter]) (by
      intro n f vf
      obtain ⟨W, wd, fw, wo⟩ := guard n (lift f) vf
      obtain ⟨j, good⟩ := test W wd (lift f) fw
      refine ⟨j, fun g eq => wo (good (lift g) ?_)⟩
      intro y hy
      rw [back, back, show f y = g y from eq hy])
  have lt : read (lift f) p < 1/2 := va fv
  rw [back, one] at lt
  norm_num at lt

theorem compact_open_guarded [T2Space Y] [CompletelyRegularSpace Y] [SecondCountableTopology Y]
    (g : GuardedBase C(Y, ℝ)) : SigmaCompactSpace Y := by
  obtain ⟨N⟩ := compact_open_network (Y := Y) (E := ℝ)
  obtain ⟨K, hk, all⟩ := cover_of_guarded N (fun f : C(Y, ℝ) => (f : Y → ℝ))
    (fun p => continuous_eval_const p) forget continuous_forget (fun _ _ => rfl)
    {K | IsCompact K} isCompact_empty (fun _ ha _ hb => ha.union hb)
    (fun _ hc => hc.isClosed) actual_compact_tests g
  exact ⟨K, hk, iUnion_eq_univ_iff.mpr all⟩

theorem baire_no_zero_dimensional_perfect_preimage {Z : Type*} [TopologicalSpace Z]
    [RegularSpace Z] (F : SigmaNetwork Z) (clop : HasClopenBase Z)
    (p : Z → C(ℕ → ℕ, ℝ)) (cp : Continuous p) (cm : IsClosedMap p)
    (onto : Function.Surjective p) : ¬∀ f, IsCompact (p ⁻¹' {f}) := by
  obtain ⟨N⟩ := compact_open_network (Y := ℕ → ℕ) (E := ℝ)
  exact fun compact => baire_not_sigma_compact
    (compact_open_guarded (guarded_image N F clop p cp cm onto compact))

end M1M3.EncirclingFunctionObstruction

namespace M1M3.SecondCountableGDeltaBases

open Set Topology TopologicalSpace
open M1M3.EncirclingNetworkBases

variable {X : Type*} [t : TopologicalSpace X]

/-- Basic opens are Gδ in some coarser second-countable topology. -/
def WeakDescription (X : Type*) [t : TopologicalSpace X] : Prop :=
  ∃ s : TopologicalSpace X, t ≤ s ∧ @SecondCountableTopology X s ∧
    ∀ U : Set X, IsOpen[t] U → ∀ x ∈ U, ∃ V : Set X, IsOpen[t] V ∧ x ∈ V ∧ V ⊆ U ∧ @IsGδ X s V

theorem of_guards (h : GuardedBase X) : WeakDescription X := by
  obtain ⟨D, cd, od, base⟩ := h
  let s := generateFrom D
  refine ⟨s, le_generateFrom od, ⟨D, cd, rfl⟩, ?_⟩
  intro U ou x hx
  obtain ⟨V, vo, xv, vu, O, ei, guard⟩ := base U ou x hx
  let P (n : ℕ) := ⋃₀ {B ∈ D | B ⊆ O n}
  have op n : IsOpen[s] (P n) := @isOpen_sUnion _ s _ fun B hb =>
    isOpen_generateFrom_of_mem hb.1
  refine ⟨V, vo, xv, vu, @isGδ_iff_eq_iInter_nat X s V |>.mpr ⟨P, op, ?_⟩⟩
  ext y
  constructor
  · intro yv
    refine mem_iInter.mpr fun n => ?_
    obtain ⟨B, bd, yb, bo⟩ := guard n y yv
    exact ⟨B, ⟨bd, bo⟩, yb⟩
  · intro yp
    rw [ei, mem_iInter]
    intro n
    obtain ⟨B, ⟨_, bo⟩, yb⟩ := mem_iInter.mp yp n
    exact bo yb

end M1M3.SecondCountableGDeltaBases

namespace M1M3.PerfectGDeltaImages

open Set Topology TopologicalSpace
open M1M3.EncirclingNetworkBases M1M3.SecondCountableGDeltaBases

variable {X Z : Type*} [tx : TopologicalSpace X] [tz : TopologicalSpace Z]

theorem guarded_image (h : GuardedBase Z) (p : Z → X) (cp : Continuous p) (cm : IsClosedMap p)
    (onto : Function.Surjective p) (compact : ∀ x, IsCompact (p ⁻¹' {x})) : GuardedBase X := by
  classical
  obtain ⟨s, leq, sc, base⟩ := of_guards h
  let : TopologicalSpace Z := tz
  let B := @countableBasis Z s sc
  have ib : @IsTopologicalBasis Z s B := @isBasis_countableBasis Z s sc
  have ob {A : Set Z} (hA : A ∈ B) : IsOpen[s] A := @IsTopologicalBasis.isOpen Z s A B ib hA
  have refineWeak {z : Z} {A : Set Z} (za : z ∈ A) (oa : IsOpen[s] A) :=
    @IsTopologicalBasis.exists_subset_of_mem_open Z s B ib z A za oa
  have : Countable B := (@countable_countableBasis Z s sc).to_subtype
  let part (T : Finset B) := ⋃ a ∈ T, a.val
  have po (T : Finset B) : IsOpen[tz] (part T) :=
    isOpen_iUnion (fun a => isOpen_iUnion (fun _ => leq _ (ob a.property)))
  let up (A : Set Z) := (p '' Aᶜ)ᶜ
  have memup (x : X) (A : Set Z) : x ∈ up A ↔ p ⁻¹' {x} ⊆ A := by
    constructor
    · intro hx z hz
      by_contra neg
      exact hx ⟨z, neg, hz⟩
    · rintro fit ⟨z, hz, eq⟩
      exact hz (fit eq)
  have mono {A C : Set Z} (sub : A ⊆ C) : up A ⊆ up C :=
    fun x hx => (memup x C).mpr (((memup x A).mp hx).trans sub)
  have openup (A : Set Z) (oa : IsOpen[tz] A) : IsOpen[tx] (up A) :=
    (cm _ oa.isClosed_compl).isOpen_compl
  have finiteWeak (x : X) (O : Set Z) (op : IsOpen[s] O) (fit : p ⁻¹' {x} ⊆ O) :
      ∃ T : Finset B, x ∈ up (part T) ∧ up (part T) ⊆ up O := by
    let K := p ⁻¹' {x}
    choose W wb zw wo using fun z : K => refineWeak (fit z.property) op
    let b (z : K) : B := ⟨W z, wb z⟩
    obtain ⟨t, cover⟩ := (compact x).elim_finite_subcover W (fun z => leq _ (ob (wb z)))
      (fun z hz => mem_iUnion.mpr ⟨⟨z, hz⟩, zw ⟨z, hz⟩⟩)
    refine ⟨t.image b, (memup _ _).mpr ?_, mono ?_⟩
    · intro z hz
      obtain ⟨y, yt, yz⟩ := mem_iUnion₂.mp (cover hz)
      exact mem_iUnion₂.mpr ⟨b y, Finset.mem_image_of_mem _ yt, yz⟩
    · intro z hz
      obtain ⟨a, at₁, za⟩ := mem_iUnion₂.mp hz
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp at₁
      exact wo y za
  refine ⟨range (fun T => up (part T)), countable_range _,
    forall_mem_range.mpr (fun T => openup _ (po T)), ?_⟩
  intro U ou x hx
  let K := p ⁻¹' {x}
  have fit (z : K) : z.val ∈ p ⁻¹' U := by
    change p z.val ∈ U
    rw [show p z.val = x from z.property]
    exact hx
  choose V vo zv vu gd using fun z : K => base _ (ou.preimage cp) z.val (fit z)
  obtain ⟨t, cover⟩ := (compact x).elim_finite_subcover V vo
    (fun z hz => mem_iUnion.mpr ⟨⟨z, hz⟩, zv ⟨z, hz⟩⟩)
  let W := ⋃ z ∈ t, V z
  have ow : IsOpen[tz] W := isOpen_iUnion (fun z => isOpen_iUnion (fun _ => vo z))
  have wg : @IsGδ Z s W := @IsGδ.biUnion _ _ s _ t.finite_toSet V (fun z _ => gd z)
  obtain ⟨O, oo, eq⟩ := (@isGδ_iff_eq_iInter_nat Z s W).mp wg
  have inter : up W = ⋂ n, up (O n) := by
    ext y
    simp only [mem_iInter, memup, eq, subset_iInter_iff]
  refine ⟨up W, openup W ow, (memup _ _).mpr cover, ?_, fun n => up (O n), inter, ?_⟩
  · intro y yh
    obtain ⟨z, rfl⟩ := onto y
    obtain ⟨k, _, zk⟩ := mem_iUnion₂.mp ((memup _ _).mp yh (show z ∈ p ⁻¹' {p z} from rfl))
    exact vu k zk
  · intro n y yh
    have fitn : p ⁻¹' {y} ⊆ O n := ((memup y W).mp yh).trans (eq ▸ iInter_subset O n)
    obtain ⟨T, yt, sub⟩ := finiteWeak y _ (oo n) fitn
    exact ⟨up (part T), mem_range_self T, yt, sub⟩

end M1M3.PerfectGDeltaImages

namespace M1M3.LindelofLayeredNetworks

open Set Topology TopologicalSpace
open M1M3.CountableTopologyNetworks

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

theorem separable_metric (T : Type*) [MetricSpace T] [LindelofSpace T] : SeparableSpace T := by
  classical
  let r (n : ℕ) := (1/2 : ℝ)^n
  have pos (n : ℕ) : 0 < r n := pow_pos (by norm_num) _
  choose A ca cover using fun n => isLindelof_univ.elim_countable_subcover
    (fun x : T => Metric.ball x (r n)) (fun _ => Metric.isOpen_ball)
    (fun x _ => mem_iUnion.mpr ⟨x, Metric.mem_ball_self (pos n)⟩)
  refine ⟨⟨⋃ n, A n, countable_iUnion ca, Metric.dense_iff.mpr ?_⟩⟩
  intro x ε ep
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one ep (show (1/2 : ℝ) < 1 by norm_num)
  obtain ⟨a, ha, xa⟩ := mem_iUnion₂.mp (cover n (Set.mem_univ x))
  exact ⟨a, Metric.mem_ball.mpr (by rw [dist_comm]; exact lt_trans (Metric.mem_ball.mp xa) hn),
    mem_iUnion.mpr ⟨n, ha⟩⟩

theorem layer_network [LindelofSpace X] (q : X → Z) (cq : Continuous q) (M : Set Z)
    (cm : IsClosed M) [MetrizableSpace M] :
    ∃ D : Set (Set X), D.Countable ∧ ∀ V : Set Z, IsOpen V → ∀ x,
      q x ∈ M → q x ∈ V → ∃ W ∈ D, x ∈ W ∧ W ⊆ q ⁻¹' V := by
  classical
  let F := q ⁻¹' M
  have : LindelofSpace F := isLindelof_iff_lindelofSpace.mp (cm.preimage cq).isLindelof
  let := TopologicalSpace.metrizableSpaceMetric M
  let h (x : F) : M := ⟨q x.val, x.property⟩
  have ch : Continuous h := (cq.comp continuous_subtypeVal).subtype_mk _
  let r : F → range h := rangeFactorization h
  have : LindelofSpace (range h) := isLindelof_iff_lindelofSpace.mp (isLindelof_range ch)
  have : SeparableSpace (range h) := separable_metric _
  let piece (B : countableBasis (range h)) := (Subtype.val : F → X) '' (r ⁻¹' B.val)
  refine ⟨range piece, countable_range _, fun V op x xm xv => ?_⟩
  let a : F := ⟨x, xm⟩
  let T : Set (range h) := (fun z : range h => z.val.val) ⁻¹' V
  have ot : IsOpen T := op.preimage (continuous_subtypeVal.comp continuous_subtypeVal)
  obtain ⟨B, hB, ab, bt⟩ := (isBasis_countableBasis (range h)).exists_subset_of_mem_open
    (show r a ∈ T from xv) ot
  let b : countableBasis (range h) := ⟨B, hB⟩
  refine ⟨piece b, mem_range_self b, ⟨a, ab, rfl⟩, ?_⟩
  rintro _ ⟨y, yb, rfl⟩
  exact bt yb

theorem network_of_layers [LindelofSpace X] (Z : ℕ → Type*) [∀ i, TopologicalSpace (Z i)]
    (q : X → ∀ i, Z i) (ind : IsInducing q) (M : (i : ℕ) → ℕ → Set (Z i))
    (closed : ∀ i j, IsClosed (M i j)) (metric : ∀ i j, MetrizableSpace (M i j))
    (cover : ∀ i z, ∃ j, z ∈ M i j) : Nonempty (Network X) := by
  classical
  let h (i : ℕ) (x : X) := q x i
  have ch (i : ℕ) : Continuous (h i) := (continuous_apply i).comp ind.continuous
  choose A ca useA using fun i j => @layer_network X (Z i) _ _ _ (h i) (ch i)
    (M i j) (closed i j) (metric i j)
  let D := ⋃ i, ⋃ j, A i j
  have cd : D.Countable := countable_iUnion (fun i => countable_iUnion (ca i))
  have : Countable D := cd.to_subtype
  let piece (s : Finset D) := ⋂ b ∈ s, b.val
  refine ⟨⟨range piece, countable_range _, ?_⟩⟩
  intro U ou x xu
  obtain ⟨W, ow, rfl⟩ := ind.isOpen_iff.mp ou
  obtain ⟨t, v, hv, sub⟩ := isOpen_pi_iff.mp ow (q x) xu
  have localTest (i : t) : ∃ a : D, x ∈ a.val ∧ a.val ⊆ h i.val ⁻¹' v i.val := by
    obtain ⟨j, xj⟩ := cover i.val (h i.val x)
    obtain ⟨C, hC, xc, cv⟩ := useA i.val j (v i.val) (hv i i.property).1 x xj (hv i i.property).2
    exact ⟨⟨C, mem_iUnion.mpr ⟨i.val, mem_iUnion.mpr ⟨j, hC⟩⟩⟩, xc, cv⟩
  choose a xa small using localTest
  let s := Finset.univ.image a
  refine ⟨piece s, mem_range_self s, mem_iInter₂.mpr (fun b hb => ?_), fun y yh => sub ?_⟩
  · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hb
    exact xa i
  · intro i hi
    let k : t := ⟨i, hi⟩
    have mem : a k ∈ s := Finset.mem_image_of_mem a (Finset.mem_univ k)
    exact small k (mem_iInter₂.mp yh (a k) mem)

end M1M3.LindelofLayeredNetworks

namespace M1M3.PerfectNagamiFunctionObstruction

open Set Topology TopologicalSpace
open M1M3.CountableTopologyNetworks M1M3.EncirclingNetworkBases
open M1M3.PerfectSigmaNetworks M1M3.LindelofLayeredNetworks
open M1M3.LayeredCoordinateBases M1M3.CompactTestNetworks
open M1M3.EncirclingFunctionObstruction M1M3.NagamiCompactTestObstruction

variable {Z X Y : Type*} [TopologicalSpace Z] [TopologicalSpace X] [TopologicalSpace Y]

theorem perfect_layer_guard (N : Network X) (p : Z → X) (cp : Continuous p) (cm : IsClosedMap p)
    (onto : Function.Surjective p) (compact : ∀ x, IsCompact (p ⁻¹' {x}))
    (S : ℕ → Type*) [∀ i, TopologicalSpace (S i)] (q : Z → ∀ i, S i)
    (ind : IsInducing q) (M : (i : ℕ) → ℕ → Set (S i))
    (closed : ∀ i j, IsClosed (M i j)) (metric : ∀ i j, MetrizableSpace (M i j))
    (cover : ∀ i z, ∃ j, z ∈ M i j) : GuardedBase X := by
  have : LindelofSpace Z := lindelof_of_compact_fibers N p cm compact
  obtain ⟨upstairs⟩ := network_of_layers S q ind M closed metric cover
  exact M1M3.PerfectGDeltaImages.guarded_image
    (countable_layer_base upstairs S q ind M closed metric cover) p cp cm onto compact

theorem compact_open_perfect [T2Space Y] [CompletelyRegularSpace Y] [SecondCountableTopology Y]
    (p : Z → C(Y, ℝ)) (cp : Continuous p) (cm : IsClosedMap p) (onto : Function.Surjective p)
    (compact : ∀ f, IsCompact (p ⁻¹' {f})) (S : ℕ → Type*) [∀ i, TopologicalSpace (S i)]
    (q : Z → ∀ i, S i) (ind : IsInducing q) (M : (i : ℕ) → ℕ → Set (S i))
    (closed : ∀ i j, IsClosed (M i j)) (metric : ∀ i j, MetrizableSpace (M i j))
    (cover : ∀ i z, ∃ j, z ∈ M i j) : SigmaCompactSpace Y := by
  obtain ⟨N⟩ := compact_open_network (Y := Y) (E := ℝ)
  exact compact_open_guarded
    (perfect_layer_guard N p cp cm onto compact S q ind M closed metric cover)

theorem baire_no_perfect_layered_preimage (p : Z → C(ℕ → ℕ, ℝ)) (cp : Continuous p)
    (cm : IsClosedMap p) (onto : Function.Surjective p) (S : ℕ → Type*)
    [∀ i, TopologicalSpace (S i)] (q : Z → ∀ i, S i) (ind : IsInducing q)
    (M : (i : ℕ) → ℕ → Set (S i)) (closed : ∀ i j, IsClosed (M i j))
    (metric : ∀ i j, MetrizableSpace (M i j)) (cover : ∀ i z, ∃ j, z ∈ M i j) :
    ¬∀ f, IsCompact (p ⁻¹' {f}) :=
  fun compact => baire_not_sigma_compact
    (compact_open_perfect p cp cm onto compact S q ind M closed metric cover)

end M1M3.PerfectNagamiFunctionObstruction

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
