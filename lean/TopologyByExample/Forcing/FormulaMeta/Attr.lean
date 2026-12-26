/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public meta import Lean.Elab.Command
public meta import Lean.Meta.Basic

/-!
# Extensible attributes `@[zf_formula]` and `@[zf_term]`

Provides persistent, cross-module environment extensions and attributes
for registering first-order definability lemmas:

- `@[zf_formula]`: registers lemmas proving `PureDelta0`, `PureFormula`,
  `TreePoset.Uniform`, or `DefinablePred` / `Definable1..3`.
- `@[zf_term]`: registers lemmas proving `CaptureFormula.Term`, `DefTerm`,
  or functional graph characterizations.

This file uses Lean 4.28's module-system `public meta` convention (matching
`Crosswalk/AssertDecl.lean`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean

/-- Persistent registry of `@[zf_formula]` declarations across modules. -/
initialize zfFormulaExt : SimplePersistentEnvExtension Name (Array Name) ←
  registerSimplePersistentEnvExtension {
    name := `TopologyByExample.Forcing.FormulaMeta.zfFormulaExt
    addImportedFn := fun arrs ↦ arrs.foldl (· ++ ·) #[]
    addEntryFn := fun s n ↦ s.push n
  }

/-- Persistent registry of `@[zf_term]` declarations across modules. -/
initialize zfTermExt : SimplePersistentEnvExtension Name (Array Name) ←
  registerSimplePersistentEnvExtension {
    name := `TopologyByExample.Forcing.FormulaMeta.zfTermExt
    addImportedFn := fun arrs ↦ arrs.foldl (· ++ ·) #[]
    addEntryFn := fun s n ↦ s.push n
  }

/-- Register the `@[zf_formula]` attribute. -/
initialize registerBuiltinAttribute {
  name := `zf_formula
  descr := "Register a lemma proving PureDelta0, PureFormula, Uniform, or DefinablePred."
  add := fun decl _ kind ↦ do
    unless kind == .global do
      throwError "@[zf_formula] only supports global declarations"
    setEnv (zfFormulaExt.addEntry (← getEnv) decl)
}

/-- Register the `@[zf_term]` attribute. -/
initialize registerBuiltinAttribute {
  name := `zf_term
  descr := "Register a lemma proving CaptureFormula.Term or DefTerm."
  add := fun decl _ kind ↦ do
    unless kind == .global do
      throwError "@[zf_term] only supports global declarations"
    setEnv (zfTermExt.addEntry (← getEnv) decl)
}

/-- Retrieve all registered `@[zf_formula]` declaration names in the current environment. -/
def getZFFormulas (env : Environment) : Array Name :=
  zfFormulaExt.getState env

/-- Retrieve all registered `@[zf_term]` declaration names in the current environment. -/
def getZFTerms (env : Environment) : Array Name :=
  zfTermExt.getState env

end TopologyByExample.Forcing.FormulaMeta
