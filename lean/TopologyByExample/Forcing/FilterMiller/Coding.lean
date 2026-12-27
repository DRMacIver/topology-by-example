/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.FilterMiller.Conditions
public import TopologyByExample.Forcing.Mathias.Basic

/-!
# Coding of conditions, and skeletons in a transitive model

A pair of sets of finite sets is coded by a set of finite sequences. Sequences of such pairs can be
chosen by dependent choice inside a transitive model, and so the construction of a
skeleton can be carried out there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {N : Set ZFSet.{u}} {p q d : Pre} {o s t : Finset ℕ} {x : ZFSet.{u}}

/-! ### Codes -/

/-- The stem of the finite sequences which code nodes. -/
noncomputable def tag : ZFSet.{u} := snoc ∅ ∅

/-- The tag is a finite sequence. -/
theorem tag_mem : tag.{u} ∈ finSeqs ZFSet.omega :=
  snoc_mem_finSeqs empty_mem_finSeqs_omega ZFSet.omega_zero

/-- The code of a pair of sets of finite sets. -/
noncomputable def cd (p : Pre) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ (∃ s ∈ p.Z, x = snoc ∅ (en s)) ∨ ∃ s ∈ p.S, x = snoc tag (en s))
    (finSeqs ZFSet.omega)

/-- The pair coded by a set. -/
def dp (x : ZFSet.{u}) : Pre := ⟨{s | snoc ∅ (en s) ∈ x}, {s | snoc tag (en s) ∈ x}⟩

/-- Adding the number of a finite set to a finite sequence gives a finite sequence. -/
theorem snoc_en_mem {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) (s : Finset ℕ) :
    snoc t (en s) ∈ finSeqs ZFSet.omega.{u} := snoc_mem_finSeqs ht (en_mem_omega s)

private theorem tag_ne : (∅ : ZFSet.{u}) ≠ tag := (Mathias.snoc_ne ∅ ∅).symm

/-- The first part of the code of a pair gives the family. -/
@[simp] theorem snoc_empty_mem_cd : snoc ∅ (en.{u} s) ∈ cd p ↔ s ∈ p.Z := by
  rw [cd, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, ⟨t, ht, he⟩ | ⟨t, ht, he⟩⟩
    · obtain rfl := en_injective (snoc_inj empty_mem_finSeqs_omega (en_mem_omega _)
        (en_mem_omega _) he)
      exact ht
    · exact (tag_ne (Mathias.snoc_stem_inj empty_mem_finSeqs_omega tag_mem (en_mem_omega _)
        (en_mem_omega _) he)).elim
  · exact fun h ↦ ⟨snoc_en_mem empty_mem_finSeqs_omega s, .inl ⟨s, h, rfl⟩⟩

/-- The second part of the code of a pair gives the nodes. -/
@[simp] theorem snoc_tag_mem_cd : snoc tag (en.{u} s) ∈ cd p ↔ s ∈ p.S := by
  rw [cd, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, ⟨t, ht, he⟩ | ⟨t, ht, he⟩⟩
    · exact (tag_ne (Mathias.snoc_stem_inj empty_mem_finSeqs_omega tag_mem (en_mem_omega _)
        (en_mem_omega _) he.symm)).elim
    · obtain rfl := en_injective (snoc_inj tag_mem (en_mem_omega _) (en_mem_omega _) he)
      exact ht
  · exact fun h ↦ ⟨snoc_en_mem tag_mem s, .inr ⟨s, h, rfl⟩⟩

/-- Decoding is a left inverse of coding. -/
@[simp] theorem dp_cd (p : Pre) : dp (cd.{u} p) = p := by
  ext s
  · exact snoc_empty_mem_cd
  · exact snoc_tag_mem_cd

/-- Different pairs have different codes. -/
theorem cd_injective : Function.Injective cd.{u} := fun p q h ↦ by rw [← dp_cd.{u} p, h, dp_cd]

/-- Codes are sets of finite sequences. -/
theorem cd_subset (p : Pre) : cd.{u} p ⊆ finSeqs ZFSet.omega := ZFSet.sep_subset

/-- A pair belonging to the model. -/
structure RealP (N : Set ZFSet.{u}) (p : Pre) : Prop where
  Z : Real N p.Z
  S : Real N p.S

variable [TransitiveModel N]

/-- Adding a term to a sequence is definable. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.snoc
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm N t) (hs : DefTerm N s) :
    DefTerm N (fun ρ ↦ snoc (t ρ) (s ρ)) := by
  refine .app2 (((PureDelta0.isSnoc 0 1 2).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl) (fun a ha b hb ↦ ?_) ht hs
  exact insert_mem (pair_mem (dom_mem ha) hb) ha

/-- The set of finite sequences belongs to each model. -/
theorem finSeqs_omega_mem : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem

/-- The tag belongs to each model. -/
theorem tag_mem_model : tag.{u} ∈ N := trans finSeqs_omega_mem tag_mem

private theorem snoc_term {T : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : DefTerm N T) {a : ZFSet.{u}}
    (ha : a ∈ N) : STerm N (fun ρ ↦ {s : Finset ℕ | snoc a (en s) ∈ T ρ}) := by
  have h2 := h.shift
  have h1 : DefinablePred N (fun ρ ↦ ∃ y ∈ (ZFSet.omega : ZFSet.{u}),
      de (Finset ℕ) y = de (Finset ℕ) (ρ 0) ∧ snoc a y ∈ T (fun n ↦ ρ (n + 1))) := by
    have he : DefinablePred N (fun ρ ↦ de (Finset ℕ) (ρ 0) = de (Finset ℕ) (ρ 1)) :=
      (Term.ofDef (.var 0)).eq (.ofDef (.var 1))
    have h3 := h2.shift
    have h4 : DefTerm N (fun ρ ↦ snoc a (ρ 0)) := .snoc (.const ha) (.var 0)
    zfdef [he, h3, h4]
  refine h1.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
  rintro ⟨y, hy, he, h⟩
  change snoc a (en (de (Finset ℕ) (ρ 0))) ∈ T (fun n ↦ ρ (n + 1))
  rwa [← he, en_de hy]

/-- Decoding is definable. -/
theorem PTerm.dp {T : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : DefTerm N T) :
    PTerm N (fun ρ ↦ dp (T ρ)) :=
  ⟨snoc_term h (empty_mem _), snoc_term h tag_mem_model⟩

/-- A pair in the model is definable from parameters. -/
theorem PTerm.const (h : RealP N p) : PTerm N (fun _ ↦ p) := ⟨.const h.Z, .const h.S⟩

/-- The values of a definable function with values in the pairs are in the model. -/
theorem PTerm.real {P : (ℕ → ZFSet.{u}) → Pre} (h : PTerm N P) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ N) : RealP N (P ρ) := ⟨h.Z.real_of hρ, h.S.real_of hρ⟩

/-- The part above a node of a pair in the model is in the model. -/
theorem RealP.above (h : RealP N p) (s : Finset ℕ) : RealP N (above s p) :=
  (PTerm.above (.const s) (.const h)).real (ρ := fun _ ↦ ∅) fun _ ↦ empty_mem _

/-- Members of the model code pairs in the model. -/
theorem RealP.dp (h : x ∈ N) : RealP N (dp x) :=
  (PTerm.dp (.const h)).real (ρ := fun _ ↦ ∅) fun _ ↦ empty_mem _

/-- The code of a pair in the model is in the model. -/
theorem RealP.cd (h : RealP N p) : cd p ∈ N := by
  refine sep_mem_of_definable ?_ finSeqs_omega_mem
  have key {T : Set (Finset ℕ)} (hT : Real N T) {a : ZFSet.{u}} (ha : a ∈ N) :
      DefinablePred N (fun ρ ↦ ∃ s ∈ T, ρ 0 = snoc a (en s)) := by
    have hT' : st T ∈ N := hT
    have h4 : DefTerm N (fun ρ ↦ snoc a (ρ 0)) := .snoc (.const ha) (.var 0)
    have h1 : DefinablePred N (fun ρ ↦ ∃ y ∈ st T, ρ 0 = snoc a y) := by zfdef [h4]
    refine h1.of_iff fun ρ _ ↦ ⟨?_, fun ⟨s, hs, h⟩ ↦ ⟨_, en_mem_st.mpr hs, h⟩⟩
    rintro ⟨y, hy, h⟩
    obtain ⟨s, hs, rfl⟩ := mem_st.mp hy
    exact ⟨s, hs, h⟩
  exact (key h.Z (empty_mem _)).or (key h.S tag_mem_model)

/-- A pair belongs to the model if and only if its code does. -/
theorem realP_iff : RealP N p ↔ cd p ∈ N := ⟨RealP.cd, fun h ↦ by simpa using RealP.dp h⟩

/-- Quantification over some pair in the model is definable. -/
theorem ex_pre {P : Pre → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (dp (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ ∃ p, RealP N p ∧ P p ρ) := by
  have h' : DefinablePred N (fun ρ ↦ ∃ x ∈ N, P (dp x) ρ) := .ex' h
  exact h'.of_iff fun ρ _ ↦ ⟨fun ⟨x, hx, h⟩ ↦ ⟨_, .dp hx, h⟩,
    fun ⟨p, hp, h⟩ ↦ ⟨_, hp.cd, by simpa using h⟩⟩

/-- Quantification over all pairs in the model is definable. -/
theorem all_pre {P : Pre → (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred N (fun ρ ↦ P (dp (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ ∀ p, RealP N p → P p ρ) :=
  (ex_pre (P := fun T ρ ↦ ¬ P T ρ) h.not).not.of_iff fun _ _ ↦ by simp

/-! ### Definability of the notions about conditions -/

section Notions

variable {P Q : (ℕ → ZFSet.{u}) → Pre} {S T : (ℕ → ZFSet.{u}) → Set (Finset ℕ)}
  {f : (ℕ → ZFSet.{u}) → Finset ℕ}

/-- Equality of definable sets is definable. -/
theorem STerm.eq (hS : STerm N S) (hT : STerm N T) : DefinablePred N (fun ρ ↦ S ρ = T ρ) :=
  ((hS.subset hT).and (hT.subset hS)).of_iff fun _ _ ↦ subset_antisymm_iff.symm

/-- Removing a point from a definable set is definable. -/
theorem STerm.sdiffSingleton (hS : STerm N S) (hf : Term N f) :
    STerm N (fun ρ ↦ S ρ \ {f ρ}) :=
  ((Term.mem (.ofDef (.var 0)) hS.shift).and (Term.eq (.ofDef (.var 0)) hf.shift).not).of_iff
    fun _ _ ↦ Iff.rfl

/-- Equality of definable pairs is definable. -/
theorem PTerm.eq (hP : PTerm N P) (hQ : PTerm N Q) : DefinablePred N (fun ρ ↦ P ρ = Q ρ) :=
  ((hP.Z.eq hQ.Z).and (hP.S.eq hQ.S)).of_iff fun _ _ ↦
    ⟨fun h ↦ Pre.ext h.1 h.2, fun h ↦ ⟨congrArg _ h, congrArg _ h⟩⟩

/-- Being a condition with a given stem is definable. -/
theorem PTerm.cond (hP : PTerm N P) (hf : Term N f) :
    DefinablePred N (fun ρ ↦ Cond (P ρ) (f ρ)) := by
  have h : DefinablePred N (fun ρ ↦ Big (P ρ).Z ∧ f ρ ∈ (P ρ).S ∧ (∀ s ∈ (P ρ).S, Ext (f ρ) s) ∧
      ∀ s ∈ (P ρ).S, ∀ z ∈ (P ρ).Z, Below s z → ∃ x ⊆ z, x.Nonempty ∧ s ∪ x ∈ (P ρ).S) := by
    rdef [hP, hf, STerm.big]
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩,
    fun ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, h3, h4⟩⟩

open Classical in
private theorem rank_eq (S : Set (Finset ℕ)) (t : Finset ℕ) : rank S t =
    Nat.rec (motive := fun _ ↦ ℕ) 0
      (fun k v ↦ if fs k ∈ S ∧ Ext (fs k) t ∧ fs k ≠ t then v + 1 else v) (code t) := by
  have key (n : ℕ) : Nat.rec (motive := fun _ ↦ ℕ) 0
      (fun k v ↦ if fs k ∈ S ∧ Ext (fs k) t ∧ fs k ≠ t then v + 1 else v) n =
      ((Finset.range n).filter fun k ↦ fs k ∈ S ∧ Ext (fs k) t ∧ fs k ≠ t).card := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Finset.range_add_one, Finset.filter_insert]
      simp only [ih]
      split_ifs
      · rw [Finset.card_insert_of_notMem (by simp)]
      · rfl
  rw [key, rank]
  refine Finset.card_bij (fun s _ ↦ code s) (fun s hs ↦ ?_) (fun s _ s' _ h ↦ code_inj h)
    fun k hk ↦ ?_
  · simp only [Finset.mem_filter, Finset.mem_powerset, Finset.mem_range, fs_code] at hs ⊢
    exact ⟨hs.2.2.1.code_lt hs.2.2.2, hs.2⟩
  · simp only [Finset.mem_filter, Finset.mem_range] at hk
    refine ⟨fs k, ?_, code_fs k⟩
    simp only [Finset.mem_filter, Finset.mem_powerset]
    exact ⟨hk.2.2.1.1, hk.2⟩

/-- The rank of a node is definable. -/
theorem STerm.rank (hS : STerm N S) (hf : Term N f) :
    Term N (fun ρ ↦ rank (S ρ) (f ρ)) := by
  classical
  simp only [rank_eq]
  exact Term.natRec (b := fun _ ↦ 0) (s := fun k v ρ ↦
    if fs k ∈ S ρ ∧ Ext (fs k) (f ρ) ∧ fs k ≠ f ρ then v + 1 else v) (.const 0)
    (.ite (by rdef [hS, hf]) (.succ (.ofDef (.var 1))) (.ofDef (.var 1))) (.enc hf)

end Notions

/-- Derive definability over a transitive model from the shape of a predicate about pairs of
sets of finite sets. The optional list gives further definability results. -/
syntax "pdef" ("[" term,* "]")? : tactic

macro_rules
| `(tactic| pdef) => `(tactic| pdef [Term.natPair])
| `(tactic| pdef [$hs,*]) => `(tactic| rdef [DefTerm.var, PTerm.dp, ex_pre, all_pre,
    PTerm.below, PTerm.above, STerm.refine, STerm.big, PTerm.cond, STerm.rank, PTerm.eq, STerm.eq,
    STerm.sdiffSingleton, Term.natPair, $hs,*])

/-! ### Dependent choice -/

/-- A definable property of pairs. -/
def DefP (N : Set ZFSet.{u}) (P : Pre → Prop) : Prop := DefinablePred N (fun ρ ↦ P (dp (ρ 0)))

/-- A definable relation between natural numbers and pairs. -/
def DefNP (N : Set ZFSet.{u}) (P : ℕ → Pre → Prop) : Prop :=
  DefinablePred N (fun ρ ↦ P (de ℕ (ρ 0)) (dp (ρ 1)))

omit [TransitiveModel N] in
/-- A property of pairs can be evaluated at a definable function. -/
theorem DefP.app {P : Pre → Prop} (h : DefP N P) {f : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hf : DefTerm N f) : DefinablePred N (fun ρ ↦ P (dp (f ρ))) :=
  Definable1.app (P := fun x ↦ P (FilterMiller.dp x)) h hf

/-- A relation between numbers and pairs can be evaluated at definable functions. -/
theorem DefNP.app {P : ℕ → Pre → Prop} (h : DefNP N P) {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t)
    (i : ℕ) : DefinablePred N (fun ρ ↦ P (t ρ) (dp (ρ i))) := by
  have h1 : DefinablePred N (fun ρ ↦ P (de ℕ (ρ 0)) (dp (ρ (i + 1)))) :=
    (h.reindex (fun | 0 => 0 | _ => i + 1)).of_iff fun _ _ ↦ Iff.rfl
  exact (ex_coded (P := fun a ρ ↦ a = t ρ ∧ P a (dp (ρ i))) (.and ht h1)).of_iff
    fun _ _ ↦ ⟨fun ⟨_, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, rfl, h⟩⟩

/-- Sequences of pairs can be chosen inside the model. -/
theorem exists_seq {𝒳 : Pre → Prop} (h𝒳 : DefP N 𝒳) {R : ℕ → Pre → Pre → Prop}
    (hR : DefinablePred N (fun ρ ↦ R (de ℕ (ρ 0)) (dp (ρ 1)) (dp (ρ 2)))) {a : Pre}
    (ha : RealP N a) (ha' : 𝒳 a)
    (htot : ∀ n p, RealP N p → 𝒳 p → ∃ q, RealP N q ∧ 𝒳 q ∧ R n p q) :
    ∃ P : ℕ → Pre, P 0 = a ∧ (∀ n, RealP N (P n) ∧ 𝒳 (P n)) ∧ (∀ n, R n (P n) (P (n + 1))) ∧
      PTerm N (fun ρ ↦ P (de ℕ (ρ 0))) := by
  let A : ZFSet.{u} := ZFSet.sep (fun x ↦ 𝒳 (dp x)) (powersetIn N (finSeqs ZFSet.omega))
  have hA : A ∈ N := sep_mem_of_definable (h𝒳.of_iff fun _ _ ↦ Iff.rfl)
    (powersetIn_mem finSeqs_omega_mem)
  have hmem {x : ZFSet.{u}} : x ∈ A ↔ x ∈ N ∧ x ⊆ finSeqs ZFSet.omega ∧ 𝒳 (dp x) := by
    rw [ZFSet.mem_sep, mem_powersetIn finSeqs_omega_mem, and_assoc]
  have hcd {p : Pre} (h : RealP N p) (h' : 𝒳 p) : cd p ∈ A :=
    hmem.mpr ⟨h.cd, cd_subset p, by rwa [dp_cd]⟩
  obtain ⟨f, hf, hF, h0, h1⟩ := exists_sequence_of_definable (M := N) hA (hcd ha ha')
    (R := fun k x y ↦ R (de ℕ k) (dp x) (dp y)) (hR.of_iff fun _ _ ↦ Iff.rfl) fun k _ x hx ↦ by
      obtain ⟨hx, -, hx'⟩ := hmem.mp hx
      obtain ⟨q, hq, hq', h⟩ := htot (de ℕ k) _ (.dp hx) hx'
      exact ⟨cd q, hcd hq hq', by rwa [dp_cd]⟩
  have hv (n : ℕ) := hmem.mp (apply_mem_codomain hF (zfNat_mem_omega n))
  refine ⟨fun n ↦ dp (apply f (zfNat n)), ?_, fun n ↦ ⟨.dp (hv n).1, (hv n).2.2⟩, fun n ↦ ?_, ?_⟩
  · change dp (apply f ∅) = a
    rw [h0, dp_cd]
  · have := h1 _ (zfNat_mem_omega n)
    rwa [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at this
  · have key (a : Finset ℕ → ZFSet.{u}) (ha : STerm N (fun ρ ↦ {s | a s ∈ ρ 0})) :
        STerm N (fun ρ ↦ {s | a s ∈ apply f (zfNat (de ℕ (ρ 0)))}) := by
      have h2 : DefinablePred N (fun ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x = de ℕ (ρ 1) ∧
          ∃ y ∈ N, ZFSet.pair x y ∈ f ∧ a (de (Finset ℕ) (ρ 0)) ∈ y) := by
        have he : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) = de ℕ (ρ 2)) :=
          (Term.ofDef (.var 0)).eq (.ofDef (.var 2))
        have ha' : DefinablePred N (fun ρ ↦ a (de (Finset ℕ) (ρ 2)) ∈ ρ 0) :=
          (ha.reindex (fun | 0 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
        zfdef [he, ha']
      refine h2.of_iff fun ρ _ ↦ ?_
      have hz {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega) : zfNat (de ℕ x) = x := zfNat_nt hx
      constructor
      · rintro ⟨x, hx, he, y, -, hy, h⟩
        change a _ ∈ apply f (zfNat (de ℕ (ρ 1)))
        rwa [← he, hz hx, apply_eq_of_mem (isFunction_of_isFunc hF) hy]
      · intro h
        refine ⟨_, zfNat_mem_omega (de ℕ (ρ 1)), nt_zfNat _, _, (hv _).1, ?_, h⟩
        exact pair_apply_mem (isFunction_of_isFunc hF)
          ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega _)
    exact ⟨key _ (snoc_term (.var 0) (empty_mem _)), key _ (snoc_term (.var 0) tag_mem_model)⟩

/-- A definable sequence of pairs can be evaluated at a definable number. -/
theorem PTerm.at {P : ℕ → Pre} (h : PTerm N (fun ρ ↦ P (de ℕ (ρ 0)))) {t : (ℕ → ZFSet.{u}) → ℕ}
    (ht : Term N t) : PTerm N (fun ρ ↦ P (t ρ)) := by
  have h1 : DefinablePred N (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ (P (de ℕ (ρ 0))).Z) :=
    (h.Z.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have h2 : DefinablePred N (fun ρ ↦ de (Finset ℕ) (ρ 1) ∈ (P (de ℕ (ρ 0))).S) :=
    (h.S.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  constructor
  · exact (ex_coded (P := fun n ρ ↦ n = t (fun n ↦ ρ (n + 1)) ∧ de (Finset ℕ) (ρ 0) ∈ (P n).Z)
      (.and ht.shift h1)).of_iff fun _ _ ↦ ⟨by rintro ⟨_, rfl, h⟩; exact h, fun h ↦ ⟨_, rfl, h⟩⟩
  · exact (ex_coded (P := fun n ρ ↦ n = t (fun n ↦ ρ (n + 1)) ∧ de (Finset ℕ) (ρ 0) ∈ (P n).S)
      (.and ht.shift h2)).of_iff fun _ _ ↦ ⟨by rintro ⟨_, rfl, h⟩; exact h, fun h ↦ ⟨_, rfl, h⟩⟩

/-! ### Skeletons -/

/-- The construction of a skeleton can be carried out in a transitive model. The pairs of the
construction stay in the class `𝒳`, and the extensions are chosen by `R` whenever `D` allows. -/
theorem exists_skeleton {𝒳 : Pre → Prop} (h𝒳 : DefP N 𝒳) {R D : ℕ → Pre → Prop}
    (hR : DefNP N R) (hD : DefNP N D)
    (hX1 : ∀ p t, RealP N p → 𝒳 p → 𝒳 ⟨p.Z, p.S \ {t}⟩)
    (hX2 : ∀ p d j t, RealP N p → 𝒳 p → RealP N d → R j d →
      𝒳 ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩)
    (hRD : ∀ p t j, RealP N p → 𝒳 p →
      (∃ d, RealP N d ∧ D j d ∧ Cond d t ∧ Below' d (above t p)) →
      ∃ d, RealP N d ∧ R j d ∧ Cond d t ∧ Below' d (above t p))
    (hcut : ∀ j d t, RealP N d → D j d → Cond d t → D j (above t d))
    (hp : RealP N p) (hpX : 𝒳 p) (hpo : Cond p o)
    (hdense : ∀ q s j, RealP N q → Cond q s → Below' q p →
      ∃ d t, RealP N d ∧ D j d ∧ Cond d t ∧ Below' d q) :
    ∃ q, RealP N q ∧ Cond q o ∧ Below' q p ∧ ∀ s ∈ q.S, s ≠ o →
      ∃ d, RealP N d ∧ R (rank q.S s) d ∧ Cond d s ∧ Below' (above s q) d := by
  let R' (j : ℕ) (d : Pre) : Prop := RealP N d ∧ R j d
  let D' (j : ℕ) (d : Pre) : Prop := RealP N d ∧ D j d
  have hstep : DefinablePred N (fun ρ ↦
      Step o R' D' (fs (de ℕ (ρ 0))) (dp (ρ 1)) (dp (ρ 2))) := by
    simp only [Step, R', D', and_assoc, and_imp]
    pdef [hR.app, hD.app]
  obtain ⟨P, h0, hP, hrun, hPt⟩ := exists_seq h𝒳
    (R := fun n ↦ Step o R' D' (fs n)) hstep hp hpX fun n p hp hpX ↦ by
    by_cases ht : fs n ∉ p.S ∨ fs n = o
    · exact ⟨p, hp, hpX, .inl ⟨ht, rfl⟩⟩
    push Not at ht
    by_cases hd : ∃ d, RealP N d ∧ D (rank p.S (fs n)) d ∧ Cond d (fs n) ∧
        Below' d (above (fs n) p)
    · obtain ⟨d, hd, hRd, hdt, hle⟩ := hRD p _ _ hp hpX hd
      refine ⟨_, ?_, hX2 p d _ (fs n) hp hpX hd hRd, .inr ⟨ht.1, ht.2, .inl
        ⟨d, ⟨hd, hRd⟩, hdt, hle, rfl⟩⟩⟩
      refine PTerm.real (P := fun _ ↦ _) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
      have := hp.S
      have := hd.S
      have := hd.Z
      pdef
    · push Not at hd
      refine ⟨_, ?_, hX1 p (fs n) hp hpX, .inr ⟨ht.1, ht.2, .inr
        ⟨fun d ⟨hd', hD'⟩ hdt ↦ hd d hd' hD' hdt, rfl⟩⟩⟩
      exact PTerm.real (P := fun _ ↦ ⟨p.Z, p.S \ {fs n}⟩) (ρ := fun _ ↦ ∅) ⟨.const hp.Z,
        .sdiffSingleton (.const hp.S) (.const _)⟩ fun _ ↦ empty_mem _
  have hr : Run o R' D' P := ⟨h0 ▸ hpo, hrun⟩
  have hQ : PTerm N (fun _ ↦ Run.result P) := by
    unfold Run.result Run.pool Run.nodes
    simp only [Set.mem_ofPred_eq]
    pdef [hPt.at]
  have hreal := hQ.real (ρ := fun _ ↦ ∅) fun _ ↦ empty_mem _
  refine ⟨_, hreal, ?_, h0 ▸ hr.result_le, fun s hs hso ↦ ?_⟩
  · refine hr.result_cond (𝒜 := {A | Real N A}) (fun j d t hd hdt ↦
      ⟨hd.1.above t, hcut j d t hd.1 hd.2 hdt⟩) (fun s hs A hA a hc j ↦ ?_)
      (big_of_classes hreal.Z)
    have hq : RealP N (Run.part P s (A ∩ {b | a < b})) := by
      refine PTerm.real (P := fun _ ↦ _) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
      have hA : Real N A := hA
      unfold Run.part Run.pool
      simp only [Set.mem_ofPred_eq]
      pdef [hPt.at]
    have hle : Below' (Run.part P s (A ∩ {b | a < b})) p := by
      refine ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩
      · obtain ⟨y, hy, hyz⟩ := hz.1.2 0 (by simp [fs, below_empty])
        obtain ⟨x, hx, hxy⟩ := hr.refine_succ 0 y hy
        exact ⟨x, h0 ▸ hx, hxy.trans hyz⟩
      · exact h0 ▸ hr.sub_le (Nat.zero_le _) hu.1
    obtain ⟨t, ht, b, hb, -, hbs⟩ := hc.exists_longer 0
    obtain ⟨d, u, hd, hD, hdu, hdle⟩ := hdense _ t j (hq.above t) (hc.above ht)
      ((above_le _ _).trans hle)
    refine ⟨d, u, ⟨hd, hD⟩, hdu, fun he ↦ hbs ?_, hdle.trans (above_le _ _)⟩
    exact he ▸ (hdle.sub hdu.stem).2.1 hb
  · obtain ⟨d, hd, h1, h2⟩ := hr.result_above hs hso
    exact ⟨d, hd.1, hd.2, h1, h2⟩

end TopologyByExample.Forcing.FilterMiller
